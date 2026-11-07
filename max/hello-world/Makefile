# Variables
frame_rate := 2
width := 1920
height := 1080
tex_scale := 12
audio_url := https://media.xiph.org/opus/samples/examples/music_48kbps.wav

include ../common.mk

# Targets
hello-world.pdf: hello-world.cld
	echo "Starting compilation"
	$(call context,${<},${@})

hello-world.wav: checksums.txt
	$(call download,${audio_url},${<},${@})

.DEFAULT_GOAL := hello-world.mp4
hello-world.mp4: hello-world.pdf hello-world.wav
	$(call video,$(word 1, ${^}),$(word 2, ${^}),${@})
