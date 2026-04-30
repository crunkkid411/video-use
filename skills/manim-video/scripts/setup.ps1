# Manim Video Skill — Setup Check
# PowerShell script to verify all prerequisites are installed

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "Manim Video Skill — Setup Check"
Write-Host ""

$errors = 0

# Check Python
try {
    $pythonVersion = python --version 2>&1
    Write-Host "  + Python $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "  x Python 3 not found" -ForegroundColor Red
    $errors++
}

# Check Manim
try {
    $manimOutput = manim --version 2>&1
    $manimVersion = $manimOutput | Select-Object -First 1
    Write-Host "  + Manim $manimVersion" -ForegroundColor Green
} catch {
    Write-Host "  x Manim not found. Install with: pip install manim" -ForegroundColor Red
    $errors++
}

# Check LaTeX (pdflatex)
try {
    $pdflatexVersion = pdflatex --version 2>&1 | Select-Object -First 1
    Write-Host "  + LaTeX (pdflatex)" -ForegroundColor Green
} catch {
    Write-Host "  x LaTeX not found. Install MiKTeX from https://miktex.org/download" -ForegroundColor Red
    $errors++
}

# Check ffmpeg
try {
    $ffmpegVersion = ffmpeg -version 2>&1 | Select-Object -First 1
    Write-Host "  + ffmpeg" -ForegroundColor Green
} catch {
    Write-Host "  x ffmpeg not found. Install via winget: winget install ffmpeg" -ForegroundColor Red
    $errors++
}

Write-Host ""
if ($errors -eq 0) {
    Write-Host "All prerequisites satisfied." -ForegroundColor Green
} else {
    Write-Host "$errors prerequisite(s) missing." -ForegroundColor Red
}
Write-Host ""
