# The Great TikZlings Christmas Extravaganza 2026 (Max's Files)
# https://github.com/TikZlings/Extravaganza2026/tree/main/max
# SPDX-License-Identifier: Zlib OR CC-BY-4.0+
# SPDX-FileCopyrightText: 2026 Max Chernoff

#################
### Variables ###
#################

# Settings
.SUFFIXES:
.SILENT:
.ONESHELL:
.DELETE_ON_ERROR:
SHELL := bash
.SHELLFLAGS := -euo pipefail -c
MAKEFLAGS += --no-builtin-rules

# Get the build mode
ifndef mode
	_ := $(error Please specify a build mode: "make mode=[draft|final]")
endif

ifeq "${mode}" "draft"
	# Use hardware encoding, which is the fastest option.
	video_codec ?= hevc_vaapi  # h.265 is faster than h.264 on my machine.
	audio_codec ?= copy  # Just copying is the fastest option.
	ffmpeg_pre_flags ?= \
		-vaapi_device '/dev/dri/renderD128' \
		-hwaccel 'vaapi' \
		# (end of variable)
	ffmpeg_post_flags ?= \
		-compression_level '0' \
		-vf 'format=nv12|vaapi,hwupload' \
		# (end of variable)
else ifeq "${mode}" "final"
	# Use software encoding, which is more compatible and higher quality.
	video_codec ?= libx264  # h.264 is the most widely supported codec.
	audio_codec ?= aac  # Ditto.
	ffmpeg_pre_flags ?=
	ffmpeg_post_flags ?= \
		-tune 'animation' \
		-preset 'slow' \
		# (end of variable)
else
    $(error "Invalid mode: ${mode}")
endif

# Configurable variables
frame_rate ?= 25  # The target frame rate, in FPS.
width ?= 1920  # The target width of the video, in pixels.
height ?= 1080  # The target height of the video, in pixels.
tex_scale ?= 12  # The size of the PDF pages.

# Derived variables
tex_width := $(shell echo "${width} / ${tex_scale}" | bc --mathlib)
tex_height := $(shell echo "${height} / ${tex_scale}" | bc --mathlib)
dpi := $(shell echo "${tex_scale} * 72" | bc --mathlib)


##############
### Macros ###
##############

# Compile a file using ConTeXt
define context =
	# $1: The input ".tex" or ".cld" file.
	# $2: The output PDF file to generate.
	echo "Compiling ${1} to ${2}..."

	if [ $(dir ${1}) != $(dir ${2}) ]; then \
		echo "Error: Input and output files must be in the same directory."
		exit 1
	fi

	cd "$(dir ${1})"
	LUAINPUTS=.. context \
			--forcecld \
			--once \
			"$(notdir ${1})" \
			--frame-rate='${frame_rate}' \
			--width='${tex_width}' \
			--height='${tex_height}' \
			--mode='${mode}' \
	| grep -vP '^.{16}>|run luametatex format|^\s*$$'

	echo "PDF generated: ${2}"
endef

define video =
	# $1: The input PDF file.
	# $2: The input audio file.
	# $3: How much to skip in the audio file, in HH:MM:SS.mmm format.
	# $4: The output video file to generate.
	echo "Encoding video ${4} from ${1} and ${2}..."

	temp_dir=$$(mktemp -d)
	trap 'rm -rf "$$temp_dir"' EXIT

	pages=$$(pdfinfo "${1}" | grep '^Pages:' | awk '{print $$2}')
	parallel \
		"pdftoppm -r ${dpi} -f {1} -l {= \$$_+=10 =} ${1} '$$temp_dir/out'" \
		::: $$(seq 1 10 $$pages)

	if [ "$$pages" -lt 10 ]; then pattern="%01d"
	elif [ "$$pages" -lt 100 ]; then pattern="%02d"
	elif [ "$$pages" -lt 1000 ]; then pattern="%03d"
	elif [ "$$pages" -lt 10000 ]; then pattern="%04d"
	else echo "Error: Too many pages in PDF file."
		exit 1
	fi

	DRI_PRIME=1 ffmpeg \
		-hide_banner -loglevel error \
		-y \
		${ffmpeg_pre_flags} \
		-framerate '${frame_rate}' \
		-i "$$temp_dir/out-$$pattern.ppm" \
		-ss '${3}' \
		-i '${2}' \
		-shortest \
		-c:a ${audio_codec} \
		-c:v ${video_codec} \
		${ffmpeg_post_flags} \
		-movflags +faststart \
		"${4}"

	echo "Video generated: ${4}"
endef

# Download a file from a URL and verify its integrity using a checksum.
define download =
	# $1: The URL to download the file from.
	# $2: The path to the checksum file.
	# $3: The path to save the downloaded file to.
	echo "Downloading ${1} to ${3} and verifying checksum..."

	# Save the file to a temporary location to avoid leaving a corrupted
	# or unverified file at the target location if something goes wrong.
	temp=$$(mktemp --directory)
	trap 'rm -rf "$$temp"' EXIT
	cd "$$temp"

	# Set the user agent to avoid being blocked; see
	# <https://foundation.wikimedia.org/wiki/Policy:Wikimedia_Foundation_User-Agent_Policy>
	# for more details.
	user_agent="wget/$$(wget --version | grep -oP '\d+\.\d+\.\d+') TikZlings/2026 (+https://github.com/TikZlings/Extravaganza2026)"

	# Download the file.
	wget \
		--user-agent="$${user_agent}" \
		--progress='none' \
		--output-document='$(notdir ${3})' \
		'${1}'

	# Verify the checksum.
	cksum --ignore-missing --strict --check '$(abspath ${2})'

	# Move the verified file to the target location.
	mv --force '$(notdir ${3})' '$(abspath ${3})'
	touch '$(abspath ${3})'
endef
