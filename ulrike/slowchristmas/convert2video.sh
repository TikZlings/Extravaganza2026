# clean up old video
rm slowchristmas.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 371 slowchristmas_repeat.pdf slowchristmas
pdftoppm -r 240 -progress slowchristmas_repeat.pdf slowchristmas

# convert to video
ffmpeg \
  -ss 00:00:00 -i slowchristmas-%03d.ppm \
  -ss 00:00:55 -i Johnny_Cash_-_The_Little_Drummer_Boy_Official_Audio-Johnny_Cash-k53FmRho8UQ.mp3 \
  -shortest slowchristmas_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i slowchristmas_raw.mp4 -o slowchristmas.mp4

# clean up
if [ -e "slowchristmas.mp4" ]; then
  rm slowchristmas-*.ppm
  rm slowchristmas_raw.mp4
fi