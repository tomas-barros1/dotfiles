function convert_mp4_mkv
    if test (count $argv) -ne 1
        echo 'Usage: convert_mp4_mkv <input.mp4>' >&2
        return 2
    end

    set input $argv[1]
    if not test -f $input
        echo "Input file not found: $input" >&2
        return 1
    end

    if not string match -rq '\.mp4$' -- $input
        echo 'Input must have a .mp4 extension' >&2
        return 2
    end

    set output (string replace -r '\.mp4$' '.mkv' -- $input)
    ffmpeg -i $input $output
end
