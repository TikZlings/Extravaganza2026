# clean up old video
rm finale.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 57 finale.pdf finale
pdftoppm -r 240 -progress finale.pdf finale

# convert to video
ffmpeg \
  -ss 00:00:00 -i finale-%03d.ppm \
  -ss 00:00:00 -i Eurovision_Anthem_Long_Theme-Eurovision_Family-SkGxxUPWJ28.mp3 \
  -shortest finale_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i finale_raw.mp4 -o finale.mp4

# clean up
if [ -e "finale.mp4" ]; then
  rm finale-*.ppm
  rm finale_raw.mp4
fi