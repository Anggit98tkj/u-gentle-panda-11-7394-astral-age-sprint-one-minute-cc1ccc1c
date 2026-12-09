# Astral Age Sprint: One Minute of Star Magic

[![Competition](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Rank](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/Anggit98tkj/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/rank.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)
[![Reward](https://make.fun/badge/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/Anggit98tkj/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c/reward.svg)](https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c)

A vertical pilot for an 80s New Age space magic fantasy series. A hooded traveller crosses a chrome desert under a nebula sky, walks a crystal temple, opens a sigil portal with a crystal, and walks on toward a dawn nebula. The traveller met in the first shot is back in the last.

## The video

`video.mp4` is a 60 second vertical video at 1080 by 1920, H.264 video with an original synth pad soundtrack made with ffmpeg. Eight shots carry one story in order: opening, temple, portal, dawn, with closer framings between the wide shots so the runtime keeps moving.

## The shots

Each shot plays 7.5 seconds with a slow push in move.

1. The traveller on the chrome dune under the nebula sky
2. The crystal temple with rings of runes
3. Closer on the traveller and the crystal in hand
4. The sigil portal opens in the sky
5. Closer on the traveller walking the temple
6. Closer on the glowing portal ring
7. Dawn, the traveller walks on toward the morning nebula
8. Closer on the traveller from behind, crystal shining bright

## How it was made

Four original stills in `stills/` were made with an image model from text prompts written for this entry. `build.sh` turns them into eight moving shots with slow push in moves, adds the soundtrack, and writes `video.mp4` and `keyframes.jpg`. Nothing in the video is borrowed: no stock footage, no sample music, no art or character from another property.

## Build

```sh
./build.sh
```

This needs only `ffmpeg` and `ffprobe`. It rebuilds `video.mp4` and `keyframes.jpg` from the stills in `stills/`.

## The entry program

`main.py` uses only the standard library. It copies `keyframes.jpg` to the output path and prints that path.

## Files

1. `video.mp4`, the entry video
2. `keyframes.jpg`, the sheet of 8 stills the judge sees
3. `main.py`, the entry program
4. `build.sh`, the program that made the video
5. `stills/shot-1.png` to `stills/shot-4.png`, the four original stills
6. `LICENSE`, MIT

## Bounty

https://make.fun/bounty/u-gentle-panda-11-7394-astral-age-sprint-one-minute-cc1ccc1c

## License

MIT. See `LICENSE`.
