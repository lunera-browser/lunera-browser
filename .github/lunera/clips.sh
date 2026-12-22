#!/bin/bash
# Wandelt shots/website/roh/<clip>.<sekunden>.mov in shots/website/<clip>.mp4 um (laeuft auf Linux)
set -u
rc=0
exec > >(tee shots/protokoll-clips.txt) 2>&1
for f in shots/website/roh/*.mov; do
  [ -f "$f" ] || continue
  n=$(basename "$f" .mov); s=${n##*.}; n=${n%.*}; o="shots/website/$n.mp4"
  # Die Aufnahme startet unterschiedlich spaet: ab der ersten Bewegung schneiden, davor 1,3 s Ruhe.
  # Vor 3 s flackert nur der Start der Aufnahme, die Handlung beginnt erst danach
  t=$(ffmpeg -hide_banner -i "$f" -an -vf "fps=60,scale=720:-2,freezedetect=n=0.0001:d=0.4" -f null - 2>&1 | sed -n 's/.*freeze_end: \([0-9.]*\).*/\1/p' | tee /tmp/ruhe.txt | awk '$1 >= 3 { print; exit }')
  a=$(awk -v t="${t:-2.3}" 'BEGIN { a = t - 1.3; print (a > 0 ? a : 0) }'); echo "$n: erste Bewegung ${t:-keine}, Schnitt ab $a (alle: $(tr "\n" " " < /tmp/ruhe.txt))"
  case "$n" in *-hoch-*) g=1080:1350 b=576;; *) g=1440:900 b=720;; esac
  ffmpeg -y -loglevel error -i "$f" -an -vf "fps=60:start_time=0,tpad=stop_mode=clone:stop_duration=$((s + 9)),trim=start=$a:duration=$s,setpts=PTS-STARTPTS,scale=$g:flags=lanczos,format=yuv420p" \
    -c:v libx264 -preset slow -crf 24 -maxrate 1900k -bufsize 3800k -movflags +faststart "$o" || rc=1
  ffmpeg -y -loglevel error -i "$o" -frames:v 1 "shots/website/$n-standbild.png" || rc=1
  ffmpeg -y -loglevel error -i "$o" -vf "fps=12,scale=$b:-2:flags=lanczos" -c:v libwebp_anim -loop 0 -quality 62 -compression_level 6 "shots/website/$n.webp" || rc=1
  echo "roh $(ffprobe -v error -select_streams v -show_entries stream=codec_name,width,height,nb_frames,duration -of csv=p=0 "$f")"
  echo "$n $(ffprobe -v error -select_streams v -show_entries stream=codec_name,width,height,pix_fmt,r_frame_rate,duration -of csv=p=0 "$o") $(stat -c %s "$o") Byte"
done
exit $rc
