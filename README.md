# backup-linux

Script de Bash que comprime una carpeta en un archivo `.tar.gz` con fecha y borra los backups antiguos. Se puede programar con cron.

## Qué hace

- Crea un backup comprimido con la fecha y la hora en el nombre.
- Borra los backups de esa misma carpeta con más de 7 días.
- Muestra un error si la carpeta de origen no existe.

## Requisitos

Linux (o WSL) con Bash, `tar` y `find`. Probado en Ubuntu 26.04 con WSL 2.

## Uso

```bash
git clone https://github.com/Cristhian161/backup-linux.git
cd backup-linux
./backup.sh CARPETA_ORIGEN [CARPETA_DESTINO]
```

Si no indicas un destino, los backups se guardan en `~/backups`.

Ejemplo:

```console
$ ./backup.sh ~/mi_proyecto
Backup creado: /home/cris/backups/mi_proyecto_2026-12-18_18-51-48.tar.gz
```

## Restaurar un backup

```bash
mkdir -p ~/restaurado
tar -xzf ~/backups/NOMBRE_DEL_BACKUP.tar.gz -C ~/restaurado
```

## Programarlo con cron

Abre tus tareas con `crontab -e` y agrega esta línea, con tus propias rutas, para ejecutarlo todos los días a las 20:00:

```cron
0 20 * * * /ruta/a/backup-linux/backup.sh /ruta/a/tu/carpeta >> /ruta/a/backup.log 2>&1
```

En WSL, cron solo funciona mientras Ubuntu está encendido.

## Configuración

Para conservar los backups más o menos tiempo, cambia `dias=7` en `backup.sh`.
