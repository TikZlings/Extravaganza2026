# clean up old video
rm DeepDown.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 252 DeepDown.pdf DeepDown
pdftoppm -r 240 -progress DeepDown.pdf DeepDown

# convert to video
ffmpeg \
  -ss 00:00:00 -i DeepDown-%03d.ppm \
  -ss 00:00:38 -i The_Beatles_-_Yellow_Submarine-The_Beatles-m2uTFF_3MaA.mp3 \
  -shortest DeepDown_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i DeepDown_raw.mp4 -o DeepDown.mp4

# clean up
if [ -e "DeepDown.mp4" ]; then
  rm DeepDown-*.ppm
  rm DeepDown_raw.mp4
fi