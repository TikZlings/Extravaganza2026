# The Great TikZlings Christmas Extravaganza 2026 (Max's Files)
# https://github.com/TikZlings/Extravaganza2026/tree/main/max
# SPDX-License-Identifier: Zlib OR CC-BY-4.0+
# SPDX-FileCopyrightText: 2026 Max Chernoff

# Variables
audio_skip := 00:00:00.000
height := 1080
width := 1920
tex_scale := 4
audio_url := https://upload.wikimedia.org/wikipedia/commons/9/9c/Four_Ruffles_and_Flourishes_and_Hail_to_the_Chief.ogg
bern_url := https://upload.wikimedia.org/wikipedia/commons/9/91/CHE_Bern_BE_COA.svg

include ../common.mk

# Targets
.PHONY: pdf
pdf: greatest-of-them-all.pdf

bern.svg: checksums.txt
	$(call download,${bern_url},${<},${@})

greatest-of-them-all.pdf: \
	greatest-of-them-all.cld \
	greatest-of-them-all.jpg \
	../common.lua \
	# (end of prerequisites)
	$(call context,${<},${@})

greatest-of-them-all.oga: checksums.txt
	$(call download,${audio_url},${<},${@})

greatest-of-them-all.notes: greatest-of-them-all.oga
	# We mark the ".notes" file as an order-only dependency and commit it to Git
	# so that users can still compile the video even if they don't have
	# aubionotes installed.
	aubionotes '${<}' > '${@}'

.DEFAULT_GOAL := greatest-of-them-all.mp4
greatest-of-them-all.mp4: \
	greatest-of-them-all.pdf \
	greatest-of-them-all.oga \
	| greatest-of-them-all.notes \
	# (end of prerequisites)
	$(call video,$(word 1, ${^}),$(word 2, ${^}),${audio_skip},${@})
