# acct

Local accounts for banix: users, groups, SIDs, domains and profiles.

| field | value |
|---|---|
| kind | lib |
| version | 0.1.0 |
| category | lib |
| lib | `acct` `dom` `feat` `ps` `sidi` |
| depends | [bdb][] |
| license | MIT |

Accounts for the commands of shadow, adduser, id and the win packages. `acct` reads and writes local users and groups (net user, net localgroup, WMI) and keeps banix fields such as shell and home in `.ini\banix.db`; `sidi` turns names into SIDs and back; `dom` finds the domain; `ps` lists processes; `feat` reads Windows optional features. `ps` and `feat` live here until they get packages of their own.

A package of [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin), a Unix-like userland for Windows written in batch.

## Install

```bat
batget install acct
```

## Status

Works. The code follows the second banix calling convention; output and exit codes match the first version.

## License

MIT, see [LICENSE.md](LICENSE.md). По-русски: [README_RU.md](README_RU.md).

[bdb]: https://github.com/slnknrr-dev/bdb-lib-in-batchfile-for-pm_batget
