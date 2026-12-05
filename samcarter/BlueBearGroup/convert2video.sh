# clean up old video
rm BlueBearGroup.mp4

# convert to png images
pdftoppm -png -r 48 -progress -singlefile -f 10 BlueBearGroup.pdf BlueBearGroup
pdftoppm -png -r 240 -progress BlueBearGroup.pdf BlueBearGroup

# convert to video
ffmpeg \
  -ss 00:00:00 -i BlueBearGroup-%03d.png \
  -ss 00:02:30 -i Blue_Man_Group_Best_PVC_Performances_Compilation-Blue_Man_Group-4_d2rwACMv4.mp3 \
  -shortest BlueBearGroup_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i BlueBearGroup_raw.mp4 -o BlueBearGroup.mp4

# clean up
if [ -e "BlueBearGroup.mp4" ]; then
  rm BlueBearGroup-*.png
  rm BlueBearGroup_raw.mp4
fi