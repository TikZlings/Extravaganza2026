# clean up old video
rm ohsusanna.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 333 ohsusanna.pdf ohsusanna
pdftoppm -r 240 -progress ohsusanna.pdf ohsusanna

# convert to video
ffmpeg \
  -ss 00:00:00 -i ohsusanna-%03d.ppm \
  -ss 00:00:18 -i Oh_Susanna_-_American_Folk_Song-Patriotic_Archive-GUPRVkhBtVA.mp3 \
  -shortest ohsusanna_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i ohsusanna_raw.mp4 -o ohsusanna.mp4

# clean up
if [ -e "ohsusanna.mp4" ]; then
  rm ohsusanna-*.ppm
  rm ohsusanna_raw.mp4
fi