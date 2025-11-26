@echo off
REM Pandoc Markdown to HTML Converter
REM Converts Phase 1 - Implementation Tasks.md to HTML with custom styling

echo Converting Markdown to HTML with Pandoc...

pandoc "Phase 1 - Implementation Tasks.md" ^
  --from markdown ^
  --to html5 ^
  --standalone ^
  --toc ^
  --toc-depth=3 ^
  --css=pandoc-style.css ^
  --metadata title="Phase 1: Implementation Tasks" ^
  --self-contained ^
  -o "Phase 1 - Implementation Tasks (Pandoc).html"

if %errorlevel% equ 0 (
    echo.
    echo Success! HTML file created: Phase 1 - Implementation Tasks (Pandoc).html
    echo.
) else (
    echo.
    echo Error: Pandoc conversion failed.
    echo Make sure Pandoc is installed: choco install pandoc
    echo.
)

pause