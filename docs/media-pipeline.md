# media-pipeline
Module: [`config/extra/media-pipeline.sh`](/config/extra/media-pipeline.sh) · Depends on: `ffmpeg`

ffmpeg operations chained through pipes, using [NUT](https://ffmpeg.org/nut.html)
between stages.

```bash
mread input.mkv | mcut 00:01:00 00:02:30 | mnorm | mfmt mp4 > out.mp4
```

## Commands
| Command                | Does                                                   |
| ---------------------- | ------------------------------------------------------ |
| `mread <file>`         | Read a file into the pipeline                          |
| `mfmt <format>`        | Output as `mp3`, `mp4`, `mkv` or any ffmpeg format     |
| `mcut [from] [to]`     | Trim (`HH:MM:SS`)                                      |
| `mnorm [I] [TP] [LRA]` | Loudness normalization (default `-16 -1.5 11`)         |
| `mcomp [crf]`          | Compress video with H.264 (default `23`)               |
| `mresize <W>x<H>`      | Resize video, `-2` keeps the aspect ratio              |
| `mmangle`              | Re-encode for WhatsApp and similar                     |

## Notes
- `mcut` buffers the whole input to a temporary file.
- `mnorm` outputs PCM audio.
- `KSCFG_DEBUG=1` shows ffmpeg's output.
