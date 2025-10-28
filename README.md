#Backup & Monitoring – wersja podstawowa

Projekt stworzony w ramach zadania domowego z administracji systemami Linux.  
Zawiera dwa proste skrypty Bash:

| Skrypt | Opis |
|--------|------|
| `backup.sh` | Wykonuje kopię zapasową katalogów `Documents` i `Pictures` do `~/backups` |
| `monitor.sh` | Monitoruje CPU, RAM i zajętość dysku; zapisuje ostrzeżenia do `~/alert.txt` |

---

## Struktura katalogów
backup-monitor-basic/
├─ scripts/
│ ├─ backup.sh
│ └─ monitor.sh
├─ README.md
├─ LICENSE
└─ .gitignore

##Instalacja
```bash
mkdir -p ~/scripts
cp scripts/*.sh ~/scripts/
chmod +x ~/scripts/*.sh
