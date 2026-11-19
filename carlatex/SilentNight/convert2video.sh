# clean up old video
rm SilentNight.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 252 SilentNight_repeat.pdf SilentNight
pdftoppm -r 240 -progress SilentNight_repeat.pdf SilentNight

# convert to video
ffmpeg \
  -ss 00:00:00 -i SilentNight-%03d.ppm \
  -ss 00:00:07 -i Tom_Waits___Silent_Night-Christine_Robakidze-KYRPhH60MRQ.mp3 \
  -shortest SilentNight_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i SilentNight_raw.mp4 -o SilentNight.mp4

# clean up
if [ -e "SilentNight.mp4" ]; then
  rm SilentNight-*.ppm
  rm SilentNight_raw.mp4
fi