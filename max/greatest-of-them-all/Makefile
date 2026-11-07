# The Great TikZlings Christmas Extravaganza 2026 (Max's Files)
# https://github.com/TikZlings/Extravaganza2026/tree/main/max
# SPDX-License-Identifier: Zlib OR CC-BY-4.0+
# SPDX-FileCopyrightText: 2026 Max Chernoff

# Variables
audio_skip := 00:00:04.000
height := 1080
width := 1300

include ../common.mk

# Targets
greatest-of-them-all.pdf: greatest-of-them-all.cld greatest-of-them-all.jpg
	$(call context,${<},${@})

greatest-of-them-all.oga: checksums.txt
	TODO

.DEFAULT_GOAL := greatest-of-them-all.mp4
greatest-of-them-all.mp4: greatest-of-them-all.pdf greatest-of-them-all.oga
	$(call video,$(word 1, ${^}),$(word 2, ${^}),${audio_skip},${@})
