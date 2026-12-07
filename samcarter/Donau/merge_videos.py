################################################################################
#
# stitching together the videos with transitions
# call with ` ~/.virtualenvs/bin/python3 merge_videos.py`
# 
################################################################################
from moviepy.editor import *
import os

# duration of the transitions between the videos
padding = 1

video_clips = [
  VideoFileClip("cruise_1_raw.mp4"),
  VideoFileClip("cruise_2_raw.mp4"),
  VideoFileClip("cruise_3_raw.mp4"),
  VideoFileClip("cruise_4_raw.mp4"),
  VideoFileClip("cruise_5_raw.mp4"),
  VideoFileClip("cruise_6_raw.mp4"),
]

################################################################################
#
# merge title and first intermission to get continious audio
#
################################################################################

video_fx_list = []
idx = 0
n = len(video_clips)
for i, video in enumerate(video_clips):
    clip = video.set_start(idx)
    if i > 0:
        clip = clip.crossfadein(padding)
    if i < n - 1:
        clip = clip.crossfadeout(padding)
    video_fx_list.append(clip)
    idx += video.duration
    
merged_video = CompositeVideoClip(video_fx_list, bg_color=(0, 0, 0))
duration = merged_video.end

audioclip = AudioFileClip("An_der_schonen_blauen_Donau_Walzer_Op._314-Daniel_Barenboim-HzamukLICm8.mp3").subclip(30,duration+30)
merged_video = merged_video.set_audio(audioclip)
merged_video.write_videofile("Donau_raw.mp4")

os.system("HandBrakeCLI --crop 0:0:0:0 -i Donau_raw.mp4 -o Donau.mp4") 
os.system("rm Donau_raw.mp4")