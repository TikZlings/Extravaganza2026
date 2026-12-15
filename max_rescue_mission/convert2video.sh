# clean up old video
rm rescue_mission.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 108 rescue_mission.pdf rescue_mission
pdftoppm -r 240 -progress rescue_mission.pdf rescue_mission

# convert to video
ffmpeg \
  -ss 00:00:00 -i rescue_mission-%03d.ppm \
  -ss 00:00:20 -i U.S._Presidential_Anthem_-_Hail_to_the_Chief-Ian_Berwick-9AIAKVst7jw.mp3 \
  -shortest rescue_mission_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i rescue_mission_raw.mp4 -o rescue_mission.mp4

# clean up
if [ -e "rescue_mission.mp4" ]; then
  rm rescue_mission-*.ppm
  rm rescue_mission_raw.mp4
fi