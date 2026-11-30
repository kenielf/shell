# shellcheck shell=sh
_kscfg_dependency_add "ffmpeg yt-dlp aria2c mediainfo"

export _ARIA2C_ARGS="--file-allocation=falloc"
export _VIDEO_FORMAT_PATTERN="mkv|mp4|webm|gif"
export _COOKIES_SOURCE="firefox"

# Reencodes a video so that it is compatible with whatsapp
whatsappify() {
    if [ -z "${1}" ] || [ -z "${2}" ]; then
        _error "videos: missing arguments for i/o"
        return 1
    fi

    ffmpeg -i "${1}" \
        -c:v h264 -profile:v baseline -level 3.0 -pix_fmt yuv420p -ac 2 \
        "${2}"
}

## Downloads a video at its highest found resolution
dlvid() {
    url="${1}"
    cookies=false
    if [ -z "${1}" ]; then
        _error "videos: missing download url"
        return 1
    elif [ "${1}" = "-c" ]; then
        if [ -z "${2}" ]; then
            _error "videos: missing download url"
            return 1
        fi
        cookies=true
        url="${2}"
    fi


    set -- \
        -f "bestvideo*+bestaudio/best" --embed-thumbnail --add-metadata \
        --downloader "aria2c" --downloader-args="aria2c:${_ARIA2C_ARGS}" \
        -o "%(title)s.%(ext)s" "${url}"

    if [ "${cookies}" = true ]; then
        set -- "${@}" --cookies-from-browser "${_COOKIES_SOURCE}"
    fi

    yt-dlp "${@}" "${url}"
}

## Returns the amount of frames a video contains
_video_get_frame_count() {
    if [ -z "${1}" ]; then
        _error "videos: missing video file"
    fi

    mediainfo --Inform="Video;%FrameCount%" "${1}"
}

## Extracts the frames of a video into a special directory
_kscfg_extract_frames() {
    if [ -z "${1}" ]; then
        _error "videos: missing video file"
    fi

    # Make sure that the video is in fact a video
    if (echo "${1}" | tr '[:upper:]' '[:lower:]' | \
        grep -Pv "\.(${_VIDEO_FORMAT_PATTERN})$" >/dev/null 2>&1
    ); then
        _error "videos: not a valid video format to extract frames from"
    fi

    # Get the amount of frames (for 0 padding)
    pad="$(_video_get_frame_count "${1}" | tr -d '\n' | wc -c)"

    # Create the directory to hold the frames
    frames_dir="$(echo "${1}" | sed -re "s/\.(${_VIDEO_FORMAT_PATTERN})//g")-frames"
    echo "${frames_dir}"
    if [ ! -d "${frames_dir}" ]; then
        _debug "videos: creating '${frames_dir}/'"
        mkdir -p "${frames_dir}"
    fi

    # Finally, extract all the frames
    ffmpeg -i "${1}" "${frames_dir}/frame-%0${pad}d.png"
}
alias extract-frames="_kscfg_extract_frames"
