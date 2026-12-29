# Formación Profesional IA, Automatización y Agentes en Azure



Comandos

git init	Crea un repositorio Git vacío en la carpeta actual (la carpeta oculta .git). A partir de ahí Git puede registrar los cambios.

git add .	Prepara para el commit todos los archivos de la carpeta y sus subcarpetas, salvo los que excluya .gitignore.

git commit -m "Inicializa proyecto AI-Engineering"	Guarda una instantánea de los archivos preparados con ese mensaje. Es el primer commit del repositorio.

git branch -M main	Renombra la rama actual a main, aunque ya exista una rama con ese nombre (eso es lo que hace -M). Se usa para seguir la convención de main en lugar de master.

git remote add origin <URL del repo>	Sirve para registrar el repositorio remoto con el nombre origin. Tal como está, da error.



git init

git add .

git commit -m "Inicializa proyecto AI-Engineering" 

git branch -M main

git remote add origin https://github.com/jesusmpt/AI-Engineering.git

git push -u origin main



Para usuario y contraseña hay 2 opciones:

Opción 1: inicio de sesión en el navegador (recomendada en Windows)

1.git config --global credential.helper manager

2.git push -u origin main

3.Sign in with your browser

4.Esperar a que suba el Código y cerrar el navegador

Opción 2: token personal de acceso

1. En GitHub, ve a Settings → Developer settings → Personal access tokens → Fine-grained tokens → Generate new token.
2. En la consola usarlo como contraseña



az login --tenant 9ff87f7c-8358-46b5-88bc-d73c09ce789f

