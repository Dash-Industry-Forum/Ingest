@echo off
rem Builder image, pinned by digest (see build.sh and README.md)
set IMG=dashif/specs-builder@sha256:22b35126c1261ade860913d1d035bce0a50f3884a45f32a6803c90129cb50f57

rem Check if OPTS is defined, if not, set default value
if "%OPTS%"=="" (
    set OPTS=-ti
)

rem Collect command-line arguments
set TARGETS=%*

rem If no arguments are provided, use "spec"
if "%TARGETS%"=="" (
    set TARGETS=spec
)

rem Add parameters to TARGETS
set TARGETS=%TARGETS% SRC=DASH-IF-Ingest.bs.md NAME=Ingest

echo Running with targets: '%TARGETS%'
docker run --rm %OPTS% -v "%cd%:/data" -p 8000:8000 %IMG% %TARGETS%

