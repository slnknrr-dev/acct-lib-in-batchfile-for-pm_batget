@rem ps: library; public: .ps.list .ps.row .ps.put .ps.clean
@for %%L in (:.ps.list :.ps.row :.ps.put :.ps.clean) do @if "%~1" == "%%L" (@shift /1&@goto %%L)
@goto ps

@rem ps(): N in env:ERRORLEVEL
@rem   processLibraryNotACommand()
:ps
@echo %~n0: process list helpers for banix commands; embed with bapp>&2
@set "ERRORLEVEL=2"&@goto .std.err.out

@rem ps.list(filter): N in env:.ps.n  S in env:.ps.name[k] .ps.pid[k] .ps.user[k] .ps.title[k]
@rem   processesThroughTasklistVerbose(tasklistFilterOrEmpty)
:.ps
  :.ps.list
@for /f "delims==" %%V in ('@set .ps. 2^>NUL') do @set "%%V="
@set ".ps.n=0"
  @if NOT exist "%WinDir%\System32\tasklist.exe" (@goto :eof)
  @if "%~1" == "" (@for /f "delims=" %%L in ('@call "%WinDir%\System32\tasklist.exe" /v /fo csv /nh 2^>NUL') do @set ".ps.l=%%L"&@call :.ps.row)
  @if NOT "%~1" == "" (@for /f "delims=" %%L in ('@call "%WinDir%\System32\tasklist.exe" /v /fo csv /nh /fi "%~1" 2^>NUL') do @set ".ps.l=%%L"&@call :.ps.row)
@set ".ps.l="
@goto :eof
  :.ps.row
@set ".ps.l=%.ps.l:~1,-1%"
@set ".ps.l=%.ps.l:","=|%"
@set ".ps.t=%.ps.l:|=%"
  @if "%.ps.t%" == "%.ps.l%" (@goto :eof)
@set /a ".ps.n+=1"
@for /f "tokens=1,2,7,9 delims=|" %%A in ("%.ps.l%") do @call :.ps.put "%%A" "%%B" "%%C" "%%D"
@goto :eof
  :.ps.put
@set ".ps.name[%.ps.n%]=%~1"&@set ".ps.pid[%.ps.n%]=%~2"&@set ".ps.user[%.ps.n%]=%~3"&@set ".ps.title[%.ps.n%]=%~4"
  @if "%~3" == "N/A" (@set ".ps.user[%.ps.n%]=")
  @if "%~4" == "N/A" (@set ".ps.title[%.ps.n%]=")
@goto :eof

@rem ps.clean(): void
@rem   removeLibraryVariables()
:.ps.clean
@for /f "delims==" %%V in ('@set .ps. 2^>NUL') do @set "%%V="
@goto :eof

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
