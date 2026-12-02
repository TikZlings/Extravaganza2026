# clean up old video
rm janosch.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 371 janosch.pdf janosch
pdftoppm -r 240 -progress janosch.pdf janosch

# convert to video
ffmpeg \
  -ss 00:00:00 -i janosch-%03d.ppm \
  -ss 00:00:18 -i Pipes_Drums_the_Black_Watch_The_Day_Thou_Gavest_Lord_Is_Ended-glenzboyz-C--rJVb0tV0.mp3 \
  -shortest janosch_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i janosch_raw.mp4 -o janosch.mp4

# clean up
if [ -e "janosch.mp4" ]; then
  rm janosch-*.ppm
  rm janosch_raw.mp4
fi