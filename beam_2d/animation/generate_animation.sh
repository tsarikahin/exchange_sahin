#!/bin/sh

FPS=10
ANIM_NAME="output.mp4"

# ffmpeg -framerate $FPS -pattern_type glob -i '*.png' -vcodec libx264 -crf 25 -pix_fmt yuv420p $ANIM_NAME

# ffmpeg -framerate $FPS -y -i 'bending_beam_2d_animated.%04d.png' -codec:v libx264 -preset veryslow -pix_fmt yuv420p -crf 18 -an $ANIM_NAME

ffmpeg -framerate $FPS -i 'bending_beam_2d_animated.%04d.png' -c:v libx264 -pix_fmt yuv420p $ANIM_NAME