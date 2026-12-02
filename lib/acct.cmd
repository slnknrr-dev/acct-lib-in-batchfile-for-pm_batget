@rem acct: library; public: .acct.root .acct.user .acct.group .acct.member .acct.member.line .acct.valid .acct.users.group .acct.home.root .acct.date .acct.profile .acct.meta .acct.run .acct.db .acct.fields .acct.fields.one .acct.fields.trim .acct.iso .acct.iso.end .acct.clean
@for %%L in (:.acct.root :.acct.user :.acct.group :.acct.member :.acct.member.line :.acct.valid :.acct.users.group :.acct.home.root :.acct.date :.acct.profile :.acct.meta :.acct.run :.acct.db :.acct.fields :.acct.fields.one :.acct.fields.trim :.acct.iso :.acct.iso.end :.acct.clean) do @if "%~1" == "%%L" (@shift /1&@goto %%L)
@goto acct

@rem acct(): N in env:ERRORLEVEL
@rem   accountLibraryNotACommand()
:acct
@echo %~n0: account helpers for banix commands; embed with bapp>&2
@set "ERRORLEVEL=2"&@goto .std.err.out

@rem acct.root(): B in env:.acct.r
@rem   isAdministratorOrDryRun()
:.acct
  :.acct.root
@set ".acct.r="
  @if defined BANIX_DRYRUN (@set ".acct.r=1"&@goto :eof)
@"%WinDir%\System32\net.exe" session >NUL 2>NUL
  @if NOT errorlevel 1 (@set ".acct.r=1"&@goto :eof)
@"%WinDir%\System32\fltmc.exe" >NUL 2>NUL
  @if NOT errorlevel 1 (@set ".acct.r=1")
@goto :eof

@rem acct.user(name): B in env:.acct.r
@rem   userExists(accountName)
:.acct.user
@set ".acct.r="
@"%WinDir%\System32\net.exe" user "%~1" >NUL 2>NUL
  @if NOT errorlevel 1 (@set ".acct.r=1")
@goto :eof

@rem acct.group(name): B in env:.acct.r
@rem   localGroupExists(groupName)
:.acct.group
@set ".acct.r="
@"%WinDir%\System32\net.exe" localgroup "%~1" >NUL 2>NUL
  @if NOT errorlevel 1 (@set ".acct.r=1")
@goto :eof

@rem acct.member(group, user): B in env:.acct.r
@rem   userIsMemberOfLocalGroup(groupName, accountName)
:.acct.member
@set ".acct.r="&@set ".acct.d="
@for /f "delims=" %%L in ('@call "%WinDir%\System32\net.exe" localgroup "%~1" 2^>NUL') do @set ".acct.l=%%L"&@call :.acct.member.line "%~2"
@set ".acct.l="&@set ".acct.d="
@goto :eof
  :.acct.member.line
  @if "%.acct.l:~0,3%" == "---" (@set ".acct.d=1"&@goto :eof)
  @if NOT defined .acct.d (@goto :eof)
@for /f "tokens=*" %%U in ("%.acct.l%") do @if /i "%%~nxU" == "%~1" @set ".acct.r=1"
@goto :eof

@rem acct.valid(name, lowercaseOnly): S in env:.acct.why
@rem   checkNameRegexAndWindowsLimits(accountName, strictLinuxRegex)
:.acct.valid
@set ".acct.why="&@set ".acct.n=%~1"
  @if NOT defined .acct.n (@set ".acct.why=empty"&@goto :eof)
  @if NOT "%.acct.n:~20,1%" == "" (@set ".acct.why=longer than 20 characters"&@goto :eof)
@set ".acct.t=x%.acct.n%x"
@set ".acct.u=%.acct.t:"={q}%"
  @if NOT "%.acct.u%" == "%.acct.t%" (@set ".acct.why=chars"&@goto :eof)
@for /f "delims=/\[]:;|,+?<>*= " %%A in ("%.acct.t%") do @if NOT "%%A" == "%.acct.t%" @set ".acct.why=chars"
  @if defined .acct.why (@goto :eof)
  @if "%~2" == "" (@goto :eof)
@set ".acct.l=%.acct.n%"
@for %%C in (a b c d e f g h i j k l m n o p q r s t u v w x y z) do @call set ".acct.l=%%.acct.l:%%C=%%C%%"
  @if NOT "%.acct.l%" == "%.acct.n%" (@set ".acct.why=regex"&@goto :eof)
@set ".acct.t=#%.acct.n%"
  @if "%.acct.t:~-1%" == "$" (@set ".acct.t=%.acct.t:~0,-1%")
@for %%C in (a b c d e f g h i j k l m n o p q r s t u v w x y z 0 1 2 3 4 5 6 7 8 9 _ -) do @call set ".acct.t=%%.acct.t:%%C=%%"
  @if NOT "%.acct.t%" == "#" (@set ".acct.why=regex"&@goto :eof)
@for %%C in (0 1 2 3 4 5 6 7 8 9 -) do @if "%.acct.n:~0,1%" == "%%C" @set ".acct.why=regex"
@goto :eof


@rem acct.usersGroup(): S in env:.acct.ug
@rem   localizedNameOfBuiltinUsers()
:.acct.users.group
@set ".acct.ug=Users"
  @if NOT exist "%WinDir%\System32\whoami.exe" (@goto :eof)
@for /f "tokens=1,3 delims=," %%A in ('@call "%WinDir%\System32\whoami.exe" /groups /fo csv /nh 2^>NUL') do @if "%%~B" == "S-1-5-32-545" @set ".acct.ug=%%~nxA"
@goto :eof

@rem acct.homeRoot(): S in env:.acct.home
@rem   profilesDirectory()
:.acct.home.root
@set ".acct.home=%SystemDrive%\Users"
@for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList" /v ProfilesDirectory 2^>NUL') do @if /i "%%A" == "ProfilesDirectory" @set ".acct.home=%%C"
@call set ".acct.home=%.acct.home%"
@goto :eof

@rem acct.date(yyyy-mm-dd): S in env:.acct.date
@rem   isoDateToLocalShortDate(isoDate)
:.acct.date
@set ".acct.date="&@set ".acct.p=dd/MM/yyyy"
@for /f "tokens=1-3 delims=-" %%A in ("%~1") do @set ".acct.y=%%A"&@set ".acct.m=%%B"&@set ".acct.dd=%%C"
  @if NOT defined .acct.dd (@goto :eof)
@for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "HKCU\Control Panel\International" /v sShortDate 2^>NUL') do @if /i "%%A" == "sShortDate" @set ".acct.p=%%C"
@for %%T in (yyyy yy y) do @call set ".acct.p=%%.acct.p:%%T=#1#%%"
@for %%T in (MM M) do @call set ".acct.p=%%.acct.p:%%T=#2#%%"
@for %%T in (dd d) do @call set ".acct.p=%%.acct.p:%%T=#3#%%"
@call set ".acct.date=%%.acct.p:#1#=%.acct.y%%%"
@call set ".acct.date=%%.acct.date:#2#=%.acct.m%%%"
@call set ".acct.date=%%.acct.date:#3#=%.acct.dd%%%"
@for %%V in (.acct.p .acct.y .acct.m .acct.dd) do @set "%%V="
@goto :eof

@rem acct.profile(name): N in env:.acct.rc  S in env:.acct.path .acct.sid .acct.rid
@rem   createUserProfileThroughUserenv(accountName)
:.acct.profile
@set ".acct.rc=4"&@set ".acct.path="&@set ".acct.sid="&@set ".acct.rid="
@set ".acct.ps=%WinDir%\System32\WindowsPowerShell\v1.0\powershell.exe"
  @if NOT exist "%.acct.ps%" (@set ".acct.ps="&@goto :eof)
@set "BANIX_ACCT_USER=%~1"
@for /f "tokens=1-3 delims=|" %%A in ('""%.acct.ps%" -NoProfile -NonInteractive -EncodedCommand JABQAHIAbwBnAHIAZQBzAHMAUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABuAD0AJABlAG4AdgA6AEIAQQBOAEkAWABfAEEAQwBDAFQAXwBVAFMARQBSAAoAdAByAHkAewAkAHMAPQAoAE4AZQB3AC0ATwBiAGoAZQBjAHQAIABTAGUAYwB1AHIAaQB0AHkALgBQAHIAaQBuAGMAaQBwAGEAbAAuAE4AVABBAGMAYwBvAHUAbgB0ACgAJABuACkAKQAuAFQAcgBhAG4AcwBsAGEAdABlACgAWwBTAGUAYwB1AHIAaQB0AHkALgBQAHIAaQBuAGMAaQBwAGEAbAAuAFMAZQBjAHUAcgBpAHQAeQBJAGQAZQBuAHQAaQBmAGkAZQByAF0AKQAuAFYAYQBsAHUAZQB9AGMAYQB0AGMAaAB7ACcAMgB8AHwAJwA7AGUAeABpAHQAIAAyAH0ACgBBAGQAZAAtAFQAeQBwAGUAIAAtAE4AYQBtAGUAcwBwAGEAYwBlACAAQgBhAG4AaQB4ACAALQBOAGEAbQBlACAAVQBzAGUAcgBFAG4AdgAgAC0ATQBlAG0AYgBlAHIARABlAGYAaQBuAGkAdABpAG8AbgAgACcAWwBEAGwAbABJAG0AcABvAHIAdAAoACIAdQBzAGUAcgBlAG4AdgAuAGQAbABsACIALABDAGgAYQByAFMAZQB0AD0AQwBoAGEAcgBTAGUAdAAuAFUAbgBpAGMAbwBkAGUAKQBdACAAcAB1AGIAbABpAGMAIABzAHQAYQB0AGkAYwAgAGUAeAB0AGUAcgBuACAAaQBuAHQAIABDAHIAZQBhAHQAZQBQAHIAbwBmAGkAbABlACgAcwB0AHIAaQBuAGcAIABzACwAcwB0AHIAaQBuAGcAIABuACwAUwB5AHMAdABlAG0ALgBUAGUAeAB0AC4AUwB0AHIAaQBuAGcAQgB1AGkAbABkAGUAcgAgAHAALAB1AGkAbgB0ACAAYwApADsAJwAKACQAYgA9AE4AZQB3AC0ATwBiAGoAZQBjAHQAIABUAGUAeAB0AC4AUwB0AHIAaQBuAGcAQgB1AGkAbABkAGUAcgAgADIANgAwAAoAJABoAD0AWwBCAGEAbgBpAHgALgBVAHMAZQByAEUAbgB2AF0AOgA6AEMAcgBlAGEAdABlAFAAcgBvAGYAaQBsAGUAKAAkAHMALAAkAG4ALAAkAGIALAAyADYAMAApAAoAaQBmACgAJABoACAALQBlAHEAIAAwACkAewAnADAAfAAnACsAJABiAC4AVABvAFMAdAByAGkAbgBnACgAKQArACcAfAAnACsAJABzADsAZQB4AGkAdAAgADAAfQAKAGkAZgAoACQAaAAgAC0AZQBxACAALQAyADEANAA3ADAAMgA0ADcAMQAzACkAewAnADMAfAB8ACcAKwAkAHMAOwBlAHgAaQB0ACAAMwB9AAoAJwAxAHwAJwArACgAJwB7ADAAOgBYADgAfQAnACAALQBmACAAJABoACkAKwAnAHwAJwArACQAcwA7AGUAeABpAHQAIAAxAA==" 2^>NUL') do @set ".acct.rc=%%A"&@set ".acct.path=%%B"&@set ".acct.sid=%%C"
@set "BANIX_ACCT_USER="&@set ".acct.ps="
  @if NOT defined .acct.sid (@goto :eof)
@for %%S in ("%.acct.sid:-=" "%") do @set ".acct.rid=%%~S"
  @if "%.acct.rc%" == "3" @for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList\%.acct.sid%" /v ProfileImagePath 2^>NUL') do @if /i "%%A" == "ProfileImagePath" @call set ".acct.path=%%C"
@goto :eof

@rem acct.meta(name, field, value): void in database
@rem   rememberExtraAccountField(accountName, fieldName, valueIn.acct.v)
:.acct.meta
@call :.acct.db
@for /f "delims==" %%V in ('@set ".acct.x." 2^>NUL') do @set "%%V="
@call "%~dp0..\..\.balib\bdb\bdb.cmd" :.bdb.load "%.acct.dbf%" "user.%.acct.mid%.%~1." ".acct.x."
@set ".acct.x.%~2=%.acct.v%"
@call "%~dp0..\..\.balib\bdb\bdb.cmd" :.bdb.save "%.acct.dbf%" "user.%.acct.mid%.%~1." ".acct.x."
@for /f "delims==" %%V in ('@set ".acct.x." 2^>NUL') do @set "%%V="
@set ".acct.mid="&@set ".acct.dbf="
@goto :eof

@rem acct.run(): N in env:.acct.rc
@rem   runOrPrintPreparedNetCommand(argumentsIn.acct.cmd)
:.acct.run
  @if defined BANIX_DRYRUN (@echo(+ net %.acct.cmd%&@set ".acct.rc=0"&@goto :eof)
@call "%WinDir%\System32\net.exe" %.acct.cmd% >NUL
@set ".acct.rc=%ERRORLEVEL%"
@goto :eof

@rem acct.db(): S in env:.acct.mid .acct.dbf
@rem   machineIdAndDatabaseFile()
:.acct.db
@set ".acct.mid=%COMPUTERNAME%"
@for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "HKLM\SOFTWARE\Microsoft\Cryptography" /v MachineGuid 2^>NUL') do @if /i "%%A" == "MachineGuid" @set ".acct.mid=%%C"
@set ".acct.dbf=%BANIX_DB%"
  @if NOT defined .acct.dbf (@set ".acct.dbf=%~dp0..\..\.ini\banix.db")
  @if NOT exist "%~dp0..\..\.ini" (@if NOT defined BANIX_DB (@set ".acct.dbf=%~dp0..\..\.ini\banix.db"))
@goto :eof

@rem acct.fields(name): N in env:.acct.fn  S in env:.acct.f[1..N]
@rem   valuesOfNetUserLines(accountName)
:.acct.fields
@for /f "delims==" %%V in ('@set .acct.f[ 2^>NUL') do @set "%%V="
@set ".acct.fn=0"
@for /f "delims=" %%L in ('@call "%WinDir%\System32\net.exe" user "%~1" 2^>NUL') do @set ".acct.l=%%L"&@call :.acct.fields.one
@set ".acct.l="
@goto :eof
  :.acct.fields.one
@set /a ".acct.fn+=1"
@set ".acct.t=%.acct.l:~29%#"
  :.acct.fields.trim
  @if "%.acct.t:~-2%" == " #" (@set ".acct.t=%.acct.t:~0,-2%#"&@goto .acct.fields.trim)
@set ".acct.f[%.acct.fn%]=%.acct.t:~0,-1%"
@set ".acct.t="
@goto :eof

@rem acct.iso(localDate): S in env:.acct.iso
@rem   localShortDateToIsoDate(localDate)
:.acct.iso
@set ".acct.iso="&@set ".acct.p=dd/MM/yyyy"
@for /f "tokens=1,2*" %%A in ('@call "%WinDir%\System32\reg.exe" query "HKCU\Control Panel\International" /v sShortDate 2^>NUL') do @if /i "%%A" == "sShortDate" @set ".acct.p=%%C"
@for %%T in (yyyy yy y) do @call set ".acct.p=%%.acct.p:%%T=Y%%"
@for %%T in (MM M) do @call set ".acct.p=%%.acct.p:%%T=M%%"
@for %%T in (dd d) do @call set ".acct.p=%%.acct.p:%%T=D%%"
@for %%T in (/ . - ",") do @call set ".acct.p=%%.acct.p:%%~T=%%"
@set ".acct.p=%.acct.p: =%"
@for %%V in (D M Y) do @set ".acct.o.%%V="
@for /f "tokens=1-3 delims=/.-, " %%A in ("%~1") do @call set ".acct.o.%.acct.p:~0,1%=%%A"&@call set ".acct.o.%.acct.p:~1,1%=%%B"&@call set ".acct.o.%.acct.p:~2,1%=%%C"
  @if NOT defined .acct.o.Y (@goto .acct.iso.end)
  @if NOT defined .acct.o.D (@goto .acct.iso.end)
  @if "%.acct.o.M:~1%" == "" (@set ".acct.o.M=0%.acct.o.M%")
  @if "%.acct.o.D:~1%" == "" (@set ".acct.o.D=0%.acct.o.D%")
  @if "%.acct.o.Y:~2%" == "" (@set ".acct.o.Y=20%.acct.o.Y%")
@set ".acct.iso=%.acct.o.Y%-%.acct.o.M%-%.acct.o.D%"
  :.acct.iso.end
@for %%V in (D M Y) do @set ".acct.o.%%V="
@set ".acct.p="
@goto :eof

@rem acct.clean(): void@rem   removeLibraryVariables()
:.acct.clean
@for /f "delims==" %%V in ('@set .acct. 2^>NUL') do @set "%%V="
@goto :eof
