@rem sidi: library; public: .sidi.load .sidi.load.wmic .sidi.load.end .sidi.row .sidi.row.g .sidi.dup .sidi.net .sidi.net.grp .sidi.net.trim .sidi.wmic
@for %%L in (:.sidi.load :.sidi.load.wmic :.sidi.load.end :.sidi.row :.sidi.row.g :.sidi.dup :.sidi.net :.sidi.net.grp :.sidi.net.trim :.sidi.wmic) do @if "%~1" == "%%L" (@shift /1&@goto %%L)
@goto sidi

@rem sidi(): N in env:ERRORLEVEL
@rem   sidLibraryNotACommand()
:sidi
@echo %~n0: account SID helpers for banix commands; embed with bapp>&2
@set "ERRORLEVEL=2"&@goto .std.err.out

@rem sidi.load(name): S in env:.sidi.sid .sidi.name .sidi.dom  N in env:.sidi.n  S in env:.sidi.s[k] .sidi.g[k]
@rem   accountSidAndGroupSidsThroughPowerShellOrWmic(accountName)
:.sidi
  :.sidi.load
@for /f "delims==" %%V in ('@set .sidi. 2^>NUL') do @set "%%V="
@set ".sidi.n=0"&@set ".sidi.who=%~1"
@set ".sidi.x=%WinDir%\System32\WindowsPowerShell\v1.0\powershell.exe"
  @if NOT exist "%.sidi.x%" (@goto .sidi.load.wmic)
@set "BANIX_ACCT_USER=%~1"
@for /f "tokens=1-3 delims=|" %%A in ('""%.sidi.x%" -NoProfile -NonInteractive -EncodedCommand JABQAHIAbwBnAHIAZQBzAHMAUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABuAD0AJABlAG4AdgA6AEIAQQBOAEkAWABfAEEAQwBDAFQAXwBVAFMARQBSAAoAdAByAHkAewAkAHMAPQAoAE4AZQB3AC0ATwBiAGoAZQBjAHQAIABTAGUAYwB1AHIAaQB0AHkALgBQAHIAaQBuAGMAaQBwAGEAbAAuAE4AVABBAGMAYwBvAHUAbgB0ACgAJABuACkAKQAuAFQAcgBhAG4AcwBsAGEAdABlACgAWwBTAGUAYwB1AHIAaQB0AHkALgBQAHIAaQBuAGMAaQBwAGEAbAAuAFMAZQBjAHUAcgBpAHQAeQBJAGQAZQBuAHQAaQBmAGkAZQByAF0AKQB9AGMAYQB0AGMAaAB7AGUAeABpAHQAIAAyAH0ACgAnAHUAfAAnACsAJABzAC4AVgBhAGwAdQBlACsAJwB8ACcAKwAkAG4ACgB0AHIAeQB7ACQAcAA9AE4AZQB3AC0ATwBiAGoAZQBjAHQAIABTAGUAYwB1AHIAaQB0AHkALgBQAHIAaQBuAGMAaQBwAGEAbAAuAFMAZQBjAHUAcgBpAHQAeQBJAGQAZQBuAHQAaQBmAGkAZQByACgAKAAkAHMALgBBAGMAYwBvAHUAbgB0AEQAbwBtAGEAaQBuAFMAaQBkAC4AVgBhAGwAdQBlACsAJwAtADUAMQAzACcAKQApADsAJwBwAHwAJwArACQAcAAuAFYAYQBsAHUAZQArACcAfAAnACsAJABwAC4AVAByAGEAbgBzAGwAYQB0AGUAKABbAFMAZQBjAHUAcgBpAHQAeQAuAFAAcgBpAG4AYwBpAHAAYQBsAC4ATgBUAEEAYwBjAG8AdQBuAHQAXQApAC4AVgBhAGwAdQBlAC4AUwBwAGwAaQB0ACgAWwBjAGgAYQByAF0AOQAyACkAWwAtADEAXQB9AGMAYQB0AGMAaAB7AH0ACgB0AHIAeQB7ACQAdQA9AFsAQQBEAFMASQBdACgAJwBXAGkAbgBOAFQAOgAvAC8AJwArACQAZQBuAHYAOgBDAE8ATQBQAFUAVABFAFIATgBBAE0ARQArACcALwAnACsAJABuAC4AUwBwAGwAaQB0ACgAWwBjAGgAYQByAF0AOQAyACkAWwAtADEAXQArACcALAB1AHMAZQByACcAKQA7AGYAbwByAGUAYQBjAGgAKAAkAGcAIABpAG4AIAAkAHUALgBHAHIAbwB1AHAAcwAoACkAKQB7ACQAZwBuAD0AJABnAC4ARwBlAHQAVAB5AHAAZQAoACkALgBJAG4AdgBvAGsAZQBNAGUAbQBiAGUAcgAoACcATgBhAG0AZQAnACwAJwBHAGUAdABQAHIAbwBwAGUAcgB0AHkAJwAsACQAbgB1AGwAbAAsACQAZwAsACQAbgB1AGwAbAApADsAdAByAHkAewAkAGcAcwA9ACgATgBlAHcALQBPAGIAagBlAGMAdAAgAFMAZQBjAHUAcgBpAHQAeQAuAFAAcgBpAG4AYwBpAHAAYQBsAC4ATgBUAEEAYwBjAG8AdQBuAHQAKAAkAGcAbgApACkALgBUAHIAYQBuAHMAbABhAHQAZQAoAFsAUwBlAGMAdQByAGkAdAB5AC4AUAByAGkAbgBjAGkAcABhAGwALgBTAGUAYwB1AHIAaQB0AHkASQBkAGUAbgB0AGkAZgBpAGUAcgBdACkALgBWAGEAbAB1AGUAOwAnAGcAfAAnACsAJABnAHMAKwAnAHwAJwArACQAZwBuAH0AYwBhAHQAYwBoAHsAfQB9AH0AYwBhAHQAYwBoAHsAfQAKAA==" 2^>NUL') do @call :.sidi.row "%%A" "%%B" "%%C"
@set "BANIX_ACCT_USER="
@goto .sidi.load.end
  :.sidi.load.wmic
@set ".sidi.x=%WinDir%\System32\wbem\wmic.exe"
  @if NOT exist "%.sidi.x%" (@goto .sidi.load.end)
@set ".sidi.q=%~1"&@call :.sidi.wmic useraccount
  @if NOT defined .sidi.r (@goto .sidi.load.end)
@call :.sidi.row u "%.sidi.r%" "%~1"
@set ".sidi.k=0"
@for /f "tokens=1-4 delims=*" %%A in ('@call "%WinDir%\System32\net.exe" user "%~1" 2^>NUL ^| "%WinDir%\System32\find.exe" "*"') do @call :.sidi.net "%%A" "%%B" "%%C" "%%D"
  :.sidi.load.end
@for %%V in (.sidi.x .sidi.q .sidi.r .sidi.k .sidi.t .sidi.who) do @set "%%V="
@goto :eof
  :.sidi.row
  @if NOT "%~1" == "u" (@goto .sidi.row.g)
@set ".sidi.sid=%~2"&@set ".sidi.name=%~3"
@set ".sidi.t=%~2"
@for %%S in ("%.sidi.t:-=" "%") do @set ".sidi.r=%%~S"
@call set ".sidi.dom=%%.sidi.t:-%.sidi.r%=%%"
@goto :eof
  :.sidi.row.g
@for /l %%I in (1,1,%.sidi.n%) do @call :.sidi.dup %%I "%~2"
  @if defined .sidi.t (@set ".sidi.t="&@goto :eof)
@set /a ".sidi.n+=1"
@set ".sidi.s[%.sidi.n%]=%~2"&@set ".sidi.g[%.sidi.n%]=%~3"
@goto :eof
  :.sidi.dup
@call set ".sidi.r=%%.sidi.s[%~1]%%"
  @if "%.sidi.r%" == "%~2" (@set ".sidi.t=1")
@goto :eof
  :.sidi.net
@set ".sidi.t=%~1"
  @if NOT "%.sidi.t:~0,1%" == " " (@set /a ".sidi.k+=1")
@set ".sidi.t="
@for %%G in ("%~2" "%~3" "%~4") do @if NOT "%%~G" == "" @set ".sidi.q=%%~G"&@call :.sidi.net.grp
@goto :eof
  :.sidi.net.grp
@set ".sidi.q=%.sidi.q%#"
  :.sidi.net.trim
  @if "%.sidi.q:~-2%" == " #" (@set ".sidi.q=%.sidi.q:~0,-2%#"&@goto .sidi.net.trim)
@set ".sidi.q=%.sidi.q:~0,-1%"
  @if NOT defined .sidi.q (@goto :eof)
@call :.sidi.wmic group
  @if defined .sidi.r (@call :.sidi.row g "%.sidi.r%" "%.sidi.q%")
@goto :eof
  :.sidi.wmic
@set ".sidi.r="
@for /f "tokens=2 delims==" %%S in ('@call "%.sidi.x%" %~1 where "name='%.sidi.q%'" get sid /value 2^>NUL ^| "%WinDir%\System32\find.exe" "="') do @for /f %%T in ("%%S") do @set ".sidi.r=%%T"
@goto :eof

@rem std.errOut(): N in env:ERRORLEVEL
@rem   returnFrozenErrorLevel()
:.std.err.out
  @set "ERRORLEVEL="&@call "%WinDir%\System32\cmd.exe" /D /K @exit /B %ERRORLEVEL%
