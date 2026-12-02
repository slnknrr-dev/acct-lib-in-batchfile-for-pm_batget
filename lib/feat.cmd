@rem feat: library; public: .feat.list .feat.row .feat.row.trim .feat.set .feat.clean
@for %%L in (:.feat.list :.feat.row :.feat.row.trim :.feat.set :.feat.clean) do @if "%~1" == "%%L" (@shift /1&@goto %%L)
@goto feat

@rem feat(): N in env:ERRORLEVEL
@rem   featureLibraryNotACommand()
:feat
@echo %~n0: Windows optional feature helpers for banix commands; embed with bapp>&2
@set "ERRORLEVEL=2"&@goto .std.err.out

@rem feat.list(): N in env:.feat.n .feat.rc  S in env:.feat.name[k] .feat.on[k]
@rem   optionalFeaturesThroughDism()
:.feat
  :.feat.list
@for /f "delims==" %%V in ('@set .feat. 2^>NUL') do @set "%%V="
@set ".feat.n=0"&@set ".feat.rc=1"
  @if NOT exist "%WinDir%\System32\Dism.exe" (@set ".feat.rc=2"&@goto :eof)
@for /f "tokens=1,2 delims=|" %%A in ('@call "%WinDir%\System32\Dism.exe" /English /Online /Get-Features /Format:Table 2^>NUL') do @call :.feat.row "%%A" "%%B"
  @if NOT "%.feat.n%" == "0" (@set ".feat.rc=0")
@goto :eof
  :.feat.row
  @if "%~2" == "" (@goto :eof)
@for /f "tokens=*" %%N in ("%~1") do @set ".feat.t=%%N"
@set ".feat.t=%.feat.t%#"
  :.feat.row.trim
  @if "%.feat.t:~-2%" == " #" (@set ".feat.t=%.feat.t:~0,-2%#"&@goto .feat.row.trim)
@set ".feat.t=%.feat.t:~0,-1%"
  @if "%.feat.t%" == "Feature Name" (@goto :eof)
@set /a ".feat.n+=1"
@set ".feat.name[%.feat.n%]=%.feat.t%"&@set ".feat.on[%.feat.n%]="
@for /f "tokens=*" %%S in ("%~2") do @if /i "%%S" == "Enabled" @set ".feat.on[%.feat.n%]=1"
@for /f "tokens=*" %%S in ("%~2") do @if /i "%%S" == "Enable Pending" @set ".feat.on[%.feat.n%]=1"
@goto :eof

@rem feat.set(name, enable|disable, extra): N in env:.feat.rc
@rem   enableOrDisableFeatureThroughDism(featureName, action, extraSwitches)
:.feat.set
@set ".feat.v=/Enable-Feature"
  @if /i "%~2" == "disable" (@set ".feat.v=/Disable-Feature")
  @if defined BANIX_DRYRUN (@echo(+ dism /Online %.feat.v% /FeatureName:%~1 %~3&@set ".feat.rc=0"&@goto :eof)
@call "%WinDir%\System32\Dism.exe" /English /Online %.feat.v% /FeatureName:%~1 /NoRestart %~3 >NUL 2>NUL
@set ".feat.rc=%ERRORLEVEL%"
@goto :eof

@rem feat.clean(): void
@rem   removeLibraryVariables()
:.feat.clean
@for /f "delims==" %%V in ('@set .feat. 2^>NUL') do @set "%%V="
@goto :eof

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
