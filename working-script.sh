#!/bin/sh

if [ -z "$SEARCH_DIR" ]; then
    echo "Error: SEARCH_DIR environment variable is not set"
    exit 1
fi

if [ ! -d "$SEARCH_DIR" ]; then
    echo "Error: Directory '$SEARCH_DIR' does not exist"
    exit 1
fi

echo "Processing directories in: $SEARCH_DIR"

VIDEO_EXTENSIONS="avi mp4 mkv mov wmv flv webm m4v mpg mpeg ts mts m2ts 3gp 3g2 f4v"

has_video_files() {
    local dir="$1"

    for ext in $VIDEO_EXTENSIONS; do
        if find "$dir" -type f \( -iname "*.$ext" \) -print -quit | grep -q .; then
            return 0
        fi
    done
    return 1
}

for dir in "$SEARCH_DIR"/*; do
    if [ ! -d "$dir" ]; then
        continue
    fi

    dir_name=$(basename "$dir")
    echo "Processing directory: $dir_name"

    if has_video_files "$dir"; then
        if [ -f "$dir/.ignore" ]; then
            rm "$dir/.ignore"
            echo "  Removed .ignore file (video files found)"
        else
            echo "  No .ignore file to remove (video files found)"
        fi
    else
        if [ ! -f "$dir/.ignore" ]; then
            touch "$dir/.ignore"
            echo "  Created .ignore file (no video files found)"
        else
            echo "  .ignore file already exists (no video files found)"
        fi
    fi
done

echo "Processing complete"
