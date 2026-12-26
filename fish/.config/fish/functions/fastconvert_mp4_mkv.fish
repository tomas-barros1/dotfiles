function fastconvert_mp4_mkv
    if test (count $argv) -ne 1
        echo 'Usage: fastconvert_mp4_mkv <input>' >&2
        return 2
    end

    set input $argv[1]
    if not test -f $input
        echo "Input file not found: $input" >&2
        return 1
    end

    set output (string replace -r '\.[^.]+$' '.mkv' -- $input)
    if test "$output" = "$input"
        set output $input.mkv
    end

    ffmpeg -i $input -c copy $output
end
