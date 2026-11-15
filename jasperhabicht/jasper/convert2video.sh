# clean up old video
rm jasper.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 371 jasper.pdf jasper
pdftoppm -r 240 -progress jasper.pdf jasper

# convert to video
ffmpeg \
  -ss 00:00:00 -i jasper-%03d.ppm \
  -ss 00:00:00 -i Phil_Harris_Bruce_Reitherman_-_The_Bare_Necessities_From_The_Jungle_Book_Sing-Along-DisneyMusicVEVO-6BH-Rxd-NBo.mp3 \
  -shortest jasper_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i jasper_raw.mp4 -o jasper.mp4

# clean up
if [ -e "jasper.mp4" ]; then
  rm jasper-*.ppm
  rm jasper_raw.mp4
fi