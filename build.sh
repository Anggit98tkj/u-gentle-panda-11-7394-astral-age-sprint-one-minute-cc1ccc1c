#!/usr/bin/env bash
# Build video.mp4 and keyframes.jpg from the four original stills in stills/.
# Each of the eight shots is one still played for 7.5 seconds with a slow
# push in, so every sampled frame belongs to a shot that plays. The sound
# is an original synth pad made with ffmpeg, no borrowed music.
set -euo pipefail
cd "$(dirname "$0")"

command -v ffmpeg >/dev/null || { echo "ffmpeg is required" >&2; exit 1; }
command -v ffprobe >/dev/null || { echo "ffprobe is required" >&2; exit 1; }

FPS=30
FRAMES=225
W=1080
H=1920

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# shot <n> <image> <zoom_end> <x_center> <y_center>
shot() {
  local n="$1" img="$2" zend="$3" xc="$4" yc="$5"
  local step
  step=$(awk -v z="$zend" 'BEGIN { printf "%.6f", (z - 1) / 225 }')
  ffmpeg -v error -y -i "$img" -vf \
    "zoompan=z='min(zoom+${step},${zend})':x='iw*${xc}-(iw/zoom/2)':y='ih*${yc}-(ih/zoom/2)':d=${FRAMES}:s=${W}x${H}:fps=${FPS}" \
    -frames:v ${FRAMES} -c:v libx264 -pix_fmt yuv420p -r ${FPS} "$work/shot-$n.mp4"
}

# Opening: the traveller on the chrome dune under the nebula sky.
shot 1 stills/shot-1.png 1.12 0.50 0.50
# The crystal temple, rings of runes and floating chrome shapes.
shot 2 stills/shot-2.png 1.12 0.50 0.50
# Closer on the traveller and the crystal in hand.
shot 3 stills/shot-1.png 1.55 0.58 0.48
# The sigil portal opens in the sky.
shot 4 stills/shot-3.png 1.12 0.50 0.50
# Closer on the traveller walking the temple.
shot 5 stills/shot-2.png 1.60 0.50 0.62
# Closer on the glowing portal ring.
shot 6 stills/shot-3.png 1.70 0.62 0.30
# Dawn: the traveller walks on toward the morning nebula.
shot 7 stills/shot-4.png 1.12 0.50 0.50
# Closer on the traveller from behind, crystal shining bright.
shot 8 stills/shot-4.png 1.60 0.55 0.62

# Original synth pad: layered sine tones in A major with a slow shimmer.
ffmpeg -v error -y -f lavfi -i \
  "aevalsrc='0.16*sin(2*PI*110*t)+0.13*sin(2*PI*164.81*t)+0.13*sin(2*PI*220*t)+0.09*sin(2*PI*277.18*t)+0.07*sin(2*PI*329.63*t)+0.04*sin(2*PI*554.37*t)*(0.5+0.5*sin(2*PI*0.07*t))':s=44100:d=60" \
  -af "afade=t=in:st=0:d=3,afade=t=out:st=55:d=5,tremolo=f=0.12:d=0.25,volume=0.9,lowpass=f=3500" \
  -t 60 "$work/audio.m4a"

printf "file '%s/shot-%d.mp4'\n" "$work" 1 > "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 2 >> "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 3 >> "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 4 >> "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 5 >> "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 6 >> "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 7 >> "$work/list.txt"
printf "file '%s/shot-%d.mp4'\n" "$work" 8 >> "$work/list.txt"

ffmpeg -v error -y -f concat -safe 0 -i "$work/list.txt" -i "$work/audio.m4a" \
  -map 0:v -map 1:a -c:v libx264 -pix_fmt yuv420p -crf 20 -preset medium \
  -c:a aac -b:a 128k -movflags +faststart -t 60 video.mp4

# Sheet of 8 stills, exactly the commands from the bounty rules.
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 video.mp4)
for i in 0 1 2 3 4 5 6 7; do
  T=$(awk -v i=$i -v d="$D" 'BEGIN { printf "%.3f", (i + 0.5) * d / 8 }')
  ffmpeg -v error -y -ss "$T" -i video.mp4 -frames:v 1 \
    -vf "scale=248:441:force_original_aspect_ratio=decrease,pad=248:441:(ow-iw)/2:(oh-ih)/2:black" "$work/still-$i.png"
done
ffmpeg -v error -y -i "$work/still-%d.png" -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 3 keyframes.jpg

# The gate refuses a sheet over 1 MiB, so fall back to lower quality.
if [ "$(stat -c%s keyframes.jpg)" -gt 1048576 ]; then
  ffmpeg -v error -y -i "$work/still-%d.png" -vf "tile=4x2:padding=4:color=black" -frames:v 1 -q:v 8 keyframes.jpg
fi

echo "Built video.mp4 and keyframes.jpg"
ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height -of default=noprint_wrappers=1 video.mp4
ls -l video.mp4 keyframes.jpg
