rm cruise_*_raw.mp4

pdftoppm -png -r 48 -progress -singlefile -f 10 cruise_6.pdf Donau

pdftoppm -r 240 -progress cruise_1.pdf cruise_1
ffmpeg -ss 00:00:00 -i cruise_1-%03d.ppm cruise_1_raw.mp4

pdftoppm -r 240 -progress cruise_2.pdf cruise_2
ffmpeg -ss 00:00:00 -i cruise_2-%03d.ppm cruise_2_raw.mp4

pdftoppm -r 240 -progress cruise_3.pdf cruise_3
ffmpeg -ss 00:00:00 -i cruise_3-%03d.ppm cruise_3_raw.mp4

pdftoppm -r 240 -progress cruise_4.pdf cruise_4
ffmpeg -ss 00:00:00 -i cruise_4-%03d.ppm cruise_4_raw.mp4

pdftoppm -r 240 -progress cruise_5.pdf cruise_5
ffmpeg -ss 00:00:00 -i cruise_5-%03d.ppm cruise_5_raw.mp4

pdftoppm -r 240 -progress cruise_6.pdf cruise_6
ffmpeg -ss 00:00:00 -i cruise_6-%03d.ppm cruise_6_raw.mp4

# clean up
rm cruise_*.ppm
