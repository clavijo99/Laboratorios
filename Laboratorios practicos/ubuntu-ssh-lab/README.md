# Laboratorio: Ubuntu SSH Lab

## Objetivo
Comprometer una maquina dentro de la red del laboratorio.

## Tareas
1. Descubrir la maquina victima en la red.
2. Identificar servicios abiertos.
3. Obtener acceso al sistema.
4. Enumerar el sistema comprometido.

## Paso 1 - Descubrir hosts
Escanea la red del laboratorio:

- Red objetivo: `172.18.0.0/24`
- Herramienta sugerida: `nmap`

Comando sugerido:

```bash
nmap -sn 172.18.0.0/24
```

## Paso 2 - Escaneo de puertos
Encuentra servicios abiertos en la maquina victima.

Comandos sugeridos:

```bash
nmap -sV <IP_VICTIMA>
```

```bash
nmap -p- -sV <IP_VICTIMA>
```

Preguntas guia:

- Que puertos estan abiertos?
- Que servicio corre en ellos?

## Paso 3 - Acceso al sistema
Si encuentras un servicio de acceso remoto:

- Intenta conectarte.
- Prueba credenciales conocidas.

Comando sugerido para SSH:

```bash
ssh student@<IP_VICTIMA>
```

## Paso 4 - Enumeracion
Una vez dentro del sistema, investiga:

- Usuario actual.
- Version del sistema.
- Permisos sudo.
- Archivos importantes.

Comandos sugeridos:

```bash
whoami
id
uname -a
cat /etc/os-release
sudo -l
ls -la /home/student
```

## Preguntas del laboratorio
1. Cual es la IP de la maquina victima?
2. Que puerto esta abierto?
3. Que servicio corre en ese puerto?
4. Que usuario obtuviste al conectarte?

## Objetivos de aprendizaje
- Descubrimiento de red.
- Escaneo de puertos.
- Enumeracion de servicios.
- Acceso SSH.
- Enumeracion Linux.

## Nota
Este laboratorio es para practica en entorno controlado y con fines educativos.
