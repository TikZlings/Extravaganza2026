#!/bin/bash

# passing a title to the intermission
# Params:
# 1: jobname
# 2: some string for the title
convert2video(){

    # compiling
    latexmk -jobname=extravaganza-intermission-$1 -pretex="\def\mytitle{$2}" -usepretex extravaganza-intermission
    
    # clean up old video
    rm $1.mp4

    # convert to images
    # convert -density 160 extravaganza-intermission-$1.pdf $1.png
    pdftoppm -r 240 -progress extravaganza-intermission-$1.pdf $1

    # convert to video
    ffmpeg -r 10 -ss 00:00:00 -i $1-%02d.ppm -ss 00:00:00 -i christmas-music-box-music.m4a -shortest $1_raw.mp4

    # repair video
    HandBrakeCLI --crop 0:0:0:0 -i $1_raw.mp4 -o $1.mp4

    # clean up
    rm $1-*.ppm
    rm $1_raw.mp4
    rm extravaganza-intermission-$1.aux
    rm extravaganza-intermission-$1.log
    rm extravaganza-intermission-$1.nav
    rm extravaganza-intermission-$1.snm
    rm extravaganza-intermission-$1.toc
    rm extravaganza-intermission-$1.out
    rm extravaganza-intermission-$1.fls
    rm extravaganza-intermission-$1.fdb_latexmk

}

# repeat an existing pdf several times
# Params:
# 1: jobname
# 2: path and name to the pdf file
# 3: number of repetitions [default 75]
repeatconvert(){

    # compiling
    latexmk -jobname=extravaganza-intermission-$1 -pretex="\def\filename{$2}\def\myrepeat{$3}" -usepretex repeat  
    
    # clean up old video
    rm $1.mp4

    # convert to images
    pdftoppm -r 240 -progress extravaganza-intermission-$1.pdf $1

    # convert to video
    ffmpeg -r 10 -ss 00:00:00 -i $1-%03d.ppm -ss 00:00:00 -i christmas-music-box-music.m4a -shortest $1_raw.mp4

    # repair video
    HandBrakeCLI --crop 0:0:0:0 -i $1_raw.mp4 -o $1.mp4

    # clean up
    rm $1-*.ppm
    rm $1_raw.mp4
    rm extravaganza-intermission-$1.aux
    rm extravaganza-intermission-$1.log
    rm extravaganza-intermission-$1.nav
    rm extravaganza-intermission-$1.snm
    rm extravaganza-intermission-$1.toc
    rm extravaganza-intermission-$1.out
    rm extravaganza-intermission-$1.fls
    rm extravaganza-intermission-$1.fdb_latexmk
        
}

# preview images
pdftoppm -png -r 48 -progress -singlefile extravaganza-titlepage.pdf icon_small
pdftoppm -png -r 100 -progress -singlefile extravaganza-titlepage.pdf icon_medium
pdftoppm -png -r 150 -progress -singlefile extravaganza-titlepage.pdf icon_large

# Converting
repeatconvert title "./extravaganza-titlepage.pdf" 101
convert2video BlueBearGroup "Blue Bear Group"
convert2video SilentNight "Silent Night"
convert2video ohsusanna "Country Folk"
convert2video DeepDown "Deep Down\par \medskip \footnotesize featuring\,\,the\,\,tikzfins\,\,package\par" 
convert2video janosch "Tribute to Janosch (1931 -- 2026)" 
convert2video Paris "Commercial Break TUG @ Paris" 
convert2video NorthPole "At the North Pole\par \medskip \footnotesize featuring\,\,the\,\,TikZpingus\,\,package\par"
convert2video plane "Top Duck\par \medskip \footnotesize Dedicated\,\,to\,\,David\,\,C.\par Grandmaster\,\,of\,\,picture-mode\par"
convert2video jasper "Bear Necessities"
convert2video Florilegium "Vola, Vola\par \medskip \footnotesize featuring\,\,the\,\,florilegium\,\,package\par"
convert2video Innsbruck "Commercial Break \mbox{Dante @ Innsbruck}"
convert2video slowchristmas "Slow Christmas"
convert2video rescue_mission "Hail to the Chief"
convert2video Donau "Commercial Break Dante @ Ulm"
convert2video finale "Grand Finale"
repeatconvert credits "./extravaganza-credits.pdf" 150
