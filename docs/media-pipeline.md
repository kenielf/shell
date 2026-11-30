# media-pipeline
Module: [`config/extra/media-pipeline.sh`](/config/extra/media-pipeline.sh) · Depends on: `ffmpeg`

Small ffmpeg commands that chain through Unix pipes instead of one long ffmpeg
invocation or intermediate files. Stages pass the media along as
[NUT](https://ffmpeg.org/nut.html), a container that carries any stream as is.
`mread` starts a pipeline and `mfmt` ends it:

```bash
mread input.mkv | mcut 00:01:00 00:02:30 | mnorm | mfmt mp4 > out.mp4
```

## Commands
| Command                  | Does                                                              |
| ------------------------ | ----------------------------------------------------------------- |
| `mread <file>`           | Read a file into the pipeline (video and audio, no re-encoding)   |
| `mfmt <format>`          | Write the pipeline out as `<format>` (see below) and drop metadata |
| `mcut [from] [to]`       | Trim to `from`..`to` (`HH:MM:SS`, default `00:00:00`)             |
| `mnorm [I] [TP] [LRA]`   | EBU R128 loudness normalization (default `-16`, `-1.5`, `11`)     |
| `mcomp [crf]`            | Re-encode video with H.264 at the given CRF (default `23`)        |
| `mresize <W>x<H>`        | Scale the video; use `-1` for one side to keep the aspect ratio   |
| `mmangle`                | Re-encode to H.264 Baseline 3.0, yuv420p, stereo, for picky platforms (e.g. WhatsApp) |

## Output formats
| `mfmt` format | Result                                                           |
| ------------- | ---------------------------------------------------------------- |
| `mp3`         | First audio stream as MP3, video dropped                         |
| `mp4`         | Streams copied into a fragmented MP4 (required when writing to a pipe) |
| `mkv`         | Streams copied into Matroska                                     |
| anything else | Passed to ffmpeg's `-f` as is, streams copied                    |

## Notes
- Stages only re-encode what they touch: `mcomp` and `mresize` copy audio,
  `mnorm` copies video.
- `mcut` buffers the whole input in a temporary file before trimming, since
  seeking a pipe isn't possible.
- `mnorm` outputs PCM audio, so finish with a format that re-encodes audio
  (such as `mp3`) or follow it with another encoding stage when size matters.
- `mcomp` and `mresize` don't pick a video encoder, so ffmpeg falls back to
  NUT's default (MPEG-4 Part 2) and `mcomp` ignores the CRF; this needs
  `-c:v libx264` to work as described.
