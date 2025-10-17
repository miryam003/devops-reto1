# Reto 1 — DevOps & Cloud (UOC)

Pequeña web estática servida con **Go** y empaquetada en **Docker**.  
La app muestra un mensaje y una imagen. El servidor de Go expone la carpeta `public/`.

## Estructura 
```
devops-reto1/
├─ Dockerfile
├─ go.mod
├─ main.go
├─ public/
│ ├─ index.html
│ └─ uoc.png
└─ README.md
```
## Requisitos

- Go **1.25.x**  
  Comprobar: `go version`
- Docker Desktop  
  Comprobar: `docker --version`

## Ejecutar en local (sin Docker)
```bash 
go run .
# Luego abre: http://localhost:8080 
```
## Ejecutar en Docker (host 8081 → contenedor 8080)

```bash
docker build -t uoc/reto1:v1 .
docker run --rm -p 8081:8080 uoc/reto1:v1
# Luego abre: http://localhost:8081
```
## Notas técnicas
- Dockerfile multietapa: compilación en `golang:1.25-alpine` y runtime `alpine:3.20`.
- El contenedor expone el puerto `8080`. En tu máquina lo mapeas a `8081` con `-p 8081:8080`.

## Comandos útiles
```bash
docker ps
docker images
docker rmi uoc/reto1:v1
```
