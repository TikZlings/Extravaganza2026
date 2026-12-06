# clean up old video
rm NorthPole.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 333 NorthPole.pdf NorthPole
pdftoppm -r 240 -progress NorthPole.pdf NorthPole

# convert to video
ffmpeg \
  -ss 00:00:00 -i NorthPole-%03d.ppm \
  -ss 00:00:00 -i Santa_s_First_Rush_-_Upbeat_Cinematic_Adventure_Orchestral_Christmas_Royalty_Free_Music-Vasil_Yatsevich_-_Background_Music_for_Video-tyTOCC_88jw.mp3 \
  -shortest NorthPole_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i NorthPole_raw.mp4 -o NorthPole.mp4

# clean up
if [ -e "NorthPole.mp4" ]; then
  rm NorthPole-*.ppm
  rm NorthPole_raw.mp4
fi