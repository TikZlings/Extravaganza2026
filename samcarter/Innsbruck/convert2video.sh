# clean up old video
rm Innsbruck.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 218 Innsbruck.pdf Innsbruck
pdftoppm -r 240 -progress Innsbruck.pdf Innsbruck

# convert to video
ffmpeg \
  -ss 00:00:00 -i Innsbruck-%03d.ppm \
  -ss 00:00:56 -i PUR_-_Adler_Sollen_Fliegen-PURband-OzygoglznM4.mp3 \
  -shortest Innsbruck_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i Innsbruck_raw.mp4 -o Innsbruck.mp4

# clean up
if [ -e "Innsbruck.mp4" ]; then
  rm Innsbruck-*.ppm
  rm Innsbruck_raw.mp4
fi