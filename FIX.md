# Fixes
## Bugs
 - [ ] `_is_number` (`config/init`) always returns 0; uses `grep -P`
 - [ ] `_join` (`config/init`) only replaces the first space
 - [ ] `batinfo -l` (`extra/system/battery`) calls undefined `min`
 - [ ] `pyenv` (`extra/languages/python`): `_cmd "python3 -m"` should be `_cmd="python3 -m"`
 - [ ] `dlvid` (`extra/videos`) passes the url to yt-dlp twice
 - [ ] `extract-frames`, `_video_get_frame_count` (`extra/videos`) don't return on error
 - [ ] `C-f` (`core/navigation`) ignores `KSCFG_BINDINGS=0`

## Minor
 - [ ] `extra/music`: missing `aria2c` dependency, errors say `videos:`
 - [x] `extra/*`: missing `# shellcheck shell=` headers
 - [ ] shellcheck: `disable` comments for intentional warnings (media-pipeline
       SC2086, navigation SC2139, ssh SC2046, python SC1091)
 - [ ] shellcheck: `git-change-key`, `extract-frames` aren't POSIX function names
 - [ ] Modules matching more than one pattern are sourced more than once
