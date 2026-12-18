# Hardcode subtitles with `hardcode_V3.bat`

`hardcode_V3.bat` looks for video files and matching `.ass` subtitle files in an input folder, then uses FFmpeg to render the subtitles directly into each video. The processed videos are saved in an output folder as MP4 files.

## Requirements

- Windows
- [FFmpeg](https://ffmpeg.org/download.html) installed and available on your `PATH` (so `ffmpeg` works in Command Prompt). FFmpeg must include the `subtitles` filter, which typically requires a build with libass.

To check FFmpeg is available, open Command Prompt and run:

```bat
ffmpeg -version
```

## Configure the folders

Open `hardcode_V3.bat` in a text editor and change the two paths near the top to your folders:

```bat
set "input_dir=C:\Users\cuniller\Cockpit\videos"
set "output_dir=C:\Users\cuniller\Cockpit\Subtitled"
```

- `input_dir` is where the videos and their `.ass` subtitle files must be located.
- `output_dir` is where the finished videos will be written. The script creates this folder if it does not already exist.

Save the file after changing the paths. Keep the quotation marks and use full Windows paths.

## Prepare your files

Put each video and its subtitle file in the input folder. They must have the same filename (the extensions differ):

```text
videos\episode01.mkv
videos\episode01.ass
videos\episode02.mp4
videos\episode02.ass
```

The script checks for these video extensions: `.mp4`, `.mkv`, `.webm`, and `.avi`. It only checks the input folder itself, not subfolders. Videos without a same-name `.ass` file are skipped.

## Run it

1. Double-click `hardcode_V3.bat`, or run it from Command Prompt.
2. Watch the window for progress and any errors.
3. Press a key when the script finishes and displays `Press any key to continue`.

For each matching pair, the output is named like this:

```text
Subtitled\episode01_subtitled.mp4
```

The script encodes video as H.264 (`libx264`) with CRF 23 and the `fast` preset, and audio as AAC at 192 kbit/s. It sets the subtitle font to Arial at size 24. Processing can take a while, depending on video length and your computer.

## Notes

- Existing output files with the same names are overwritten without a prompt.
- If FFmpeg reports that the `subtitles` filter is unavailable, install/use an FFmpeg build with libass support.
- Keep the Command Prompt window open until processing finishes; the final `pause` waits for a keypress.
