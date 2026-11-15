# clean up old video
rm plane.mp4

# convert to images
pdftoppm -png -r 48 -progress -singlefile -f 252 plane.pdf plane
pdftoppm -r 240 -progress plane.pdf plane

# convert to video
ffmpeg \
  -ss 00:00:00 -i plane-%03d.ppm \
  -ss 00:01:25 -i Harold_Faltermeyer_Steve_Stevens_-_Top_Gun_Anthem_Official_Video_Full_HD_Remastered_Upscaled-Enhanced_Music_Videos-wpvAKF00VNI.mp3 \
  -shortest plane_raw.mp4

# repair video
HandBrakeCLI --crop 0:0:0:0  -i plane_raw.mp4 -o plane.mp4

# clean up
if [ -e "plane.mp4" ]; then
  rm plane-*.ppm
  rm plane_raw.mp4
fi