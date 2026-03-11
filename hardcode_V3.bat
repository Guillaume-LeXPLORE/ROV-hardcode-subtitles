@echo off
setlocal enabledelayedexpansion

:: Configuration des dossiers
set "input_dir=C:\Users\cuniller\Cockpit\videos"
set "output_dir=C:\Users\cuniller\Cockpit\Subtitled"

:: Formats vidéo supportés
set "video_extensions=mp4 mkv webm avi"

:: Vérifier si les dossiers existent
if not exist "%input_dir%" (
    echo Le dossier input n'existe pas : %input_dir%
    pause
    exit /b
)

if not exist "%output_dir%" (
    mkdir "%output_dir%"
)

echo Traitement des fichiers dans %input_dir%...
echo.

:: Parcourir tous les fichiers vidéo dans le dossier input
for %%E in (%video_extensions%) do (
    for %%F in ("%input_dir%\*.%%E") do (
        set "video_file=%%~nF"
        set "video_path=%%F"
        set "video_ext=%%~xF"

        :: Chercher le fichier ASS correspondant (même nom sans extension)
        set "ass_file="
        for %%A in ("%input_dir%\!video_file!.ass") do (
            if exist "%%A" (
                set "ass_file=%%~nxA"
                set "ass_path=%%~fA"
            )
        )

        if defined ass_file (
            echo Traitement de : "!video_file!!video_ext!" avec "!ass_file!"
            :: Échapper les caractères spéciaux dans le chemin du fichier ASS
            set "escaped_ass_path=!ass_path:\=\\!"
            set "escaped_ass_path=!escaped_ass_path::=\:!"
            set "escaped_ass_path=!escaped_ass_path:'=\'!"

            :: Exécuter FFmpeg pour hardcoder les sous-titres
            ffmpeg -i "!video_path!" -vf "subtitles='!escaped_ass_path!':force_style='FontName=Arial,FontSize=24'" -c:v libx264 -crf 23 -preset fast -c:a aac -b:a 192k -y "%output_dir%\!video_file!_subtitled.mp4"

            if !errorlevel! equ 0 (
                echo Sous-titres ajoutés avec succès : "!video_file!_subtitled.mp4"
            ) else (
                echo Erreur lors du traitement de "!video_file!!video_ext!"
            )
        ) else (
            echo Aucun fichier ASS correspondant trouvé pour "!video_file!!video_ext!"
        )
        echo.
    )
)

echo Traitement terminé.
pause
