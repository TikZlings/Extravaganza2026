# clean up old video
rm Florilegium.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 252 Florilegium.pdf Florilegium
pdftoppm -r 240 -progress Florilegium.pdf Florilegium

# convert to video
ffmpeg \
  -ss 00:00:00 -i Florilegium-%03d.ppm \
  -ss 00:00:45 -i Katia_Svizzero_-_L_Ape_Maia_Sigla_1980-Bim_Bum_Bam_-_Cartoni_Animati-cq2FYGQwcWI.mp3 \
  -shortest Florilegium_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i Florilegium_raw.mp4 -o Florilegium.mp4

# clean up
if [ -e "Florilegium.mp4" ]; then
  rm Florilegium-*.ppm
  rm Florilegium_raw.mp4
fi