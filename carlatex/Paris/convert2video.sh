# clean up old video
rm Paris.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 252 Paris.pdf Paris
pdftoppm -r 240 -progress Paris.pdf Paris

# convert to video
ffmpeg \
  -ss 00:00:00 -i Paris-%03d.ppm \
  -ss 00:00:05 -i Ca_Ira_-_French_Revolution_Song_ENG_subs-Torchwave-j1YU0fj7VrA.mp3 \
  -shortest Paris_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i Paris_raw.mp4 -o Paris.mp4

# clean up
if [ -e "Paris.mp4" ]; then
  rm Paris-*.ppm
  rm Paris_raw.mp4
fi