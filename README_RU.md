# acct

Локальные учётные записи для banix: пользователи, группы, SID, домены и профили.

| field | value |
|---|---|
| kind | lib |
| version | 0.1.0 |
| category | lib |
| lib | `acct` `dom` `feat` `ps` `sidi` |
| depends | [bdb][] |
| license | MIT |

Учётные записи для команд shadow, adduser, id и пакетов win. `acct` читает и пишет локальных пользователей и группы (net user, net localgroup, WMI) и хранит поля banix, такие как shell и home, в `.ini\banix.db`; `sidi` переводит имена в SID и обратно; `dom` определяет домен; `ps` перечисляет процессы; `feat` читает дополнительные компоненты Windows. `ps` и `feat` живут здесь, пока не получат свои пакеты.

Пакет [banix](https://github.com/slnknrr-dev/banix-system-in-batchfile-for-sysadmin) — Unix-подобного окружения для Windows на batch.

## Установка

```bat
batget install acct
```

## Состояние

Работает. Код следует второму соглашению о вызове banix; вывод и коды выхода совпадают с первой версией.

## Лицензия

MIT, см. [LICENSE.md](LICENSE.md). English: [README.md](README.md).

[bdb]: https://github.com/slnknrr-dev/bdb-lib-in-batchfile-for-pm_batget
