# The Great TikZlings Christmas Extravaganza 2026 (Max's Files)
# https://github.com/TikZlings/Extravaganza2026/tree/main/max
# SPDX-License-Identifier: Zlib OR CC-BY-4.0+
# SPDX-FileCopyrightText: 2026 Max Chernoff

# Variables
frame_rate := 60
width := 3840
height := 2160
audio_url := https://upload.wikimedia.org/wikipedia/commons/b/b2/Beethoven_-_32_Variations_in_C_Minor%2C_WoO_80.ogg
audio_skip := 00:00:04.000
codec := h264_vaapi

include ../common.mk

# Targets
hello-world.pdf: hello-world.cld
	echo "Starting compilation"
	$(call context,${<},${@})

hello-world.oga: checksums.txt
	echo "Starting audio download"
	$(call download,${audio_url},${<},${@})

.DEFAULT_GOAL := hello-world.mp4
hello-world.mp4: hello-world.pdf hello-world.oga
	echo "Starting video encoding"
	$(call video,$(word 1, ${^}),$(word 2, ${^}),${audio_skip},${@})
