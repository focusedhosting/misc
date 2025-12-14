# 🚀 Dev Environment Bootstrap
Colección de scripts y configuraciones predefinidas para desplegar entornos de desarrollo web en minutos. Ideal para desarrolladores que necesitan entornos consistentes, estudiantes aprendiendo mejores prácticas, o profesionales que valoran su tiempo.

### ATENCIÓN: Este es un proyecto en desarrollo, aun no es estable.

## ✨ Características
- Menu Interactivo.
- Instalación automatizada de stacks completos WordPress, Laravel.
- Configuraciones completas o modulares listas para usar con Vagrant.
- Bash scripts bien documentados y modulares.
- Multiplataforma - funciona en Linux, macOS y WSL.

## 📦 Stacks Disponibles
### 🟦 WordPress Full Stack
- Instalación completa con servidor web Apache
- Base de datos MySQL/MariaDB preconfigurada
- SSL local, caché y optimizaciones de desarrollo
- Adminer y herramientas de depuración

### 🟨 Laravel Development Suite
- Entorno con todas las extensiones PHP requeridas
- Node.js, Composer y dependencias preinstaladas
- Base de datos, Redis y colas configuradas
- Mailpit para testing de emails

## 🔧 Plantillas de Configuración
- Vagrantfiles para VirtualBox
- Configuraciones de servidor listas para producción

## 🚀 Comenzando
### Prerrequisitos
- Git instalado
- Bash shell (Linux/macOS/WSL)
- Para scripts Vagrant: Vagrant + VirtualBox

### Uso Básico
```
# Clonar el repositorio
git clone https://github.com/focusedhosting/misc.git
```

### Uso Interactivo(recomendado si quieres isntalar todo desde cero)
_*Asumiendo que tienes vagrant y virtualbox/similar instalado_. 
Una vez clonado el repositorio, desde tu máquina host ejecuta:
```
# navega hasta donde descargaste el repositorio
cd misc
# ejecuta start.sh para usar el asistente
sudo ./start.sh
```
Usar el menú y seguir las instrucciones que aparecerán en pantalla. Este modo interactivo te ayudará a crear una máquina virtual con SO y dependencias incuidas, o seleccionar una existente, y ejecutar la instalación de stack de desarrollo en particular.


### Uso Modular
Este modo es útil cuando tienes una máquina virtual corriendo y deseas instalar solo el Stack, o el Stack y algunas dependencias, o solo algunas dependencias.
```
# Ver stacks disponibles
cd misc
ls stacks/

# Copiar en un directorio propio el stack que necesitas levantar
cp -r stacks/wordpress ~/Documentos/Proyectos/tuproyecto-box/html
```
#### luego, desde tu máquina virtual
```
# Ejecutar instalador de WordPress
cd tuproyecto-box/html
chmod +x install.sh
./install.sh
```
### O si prefieres usar Vagrant
Con Vagrant puedes instalar un stack completo sin esfuerzo.
Por ejemplo, si quieres levantar un stack full para WordPress, con Apache, MySQL y PHP listo:

```
# Copiar en un directorio propio el stack que necesitas levantar
cp -r stacks/wordpress ~/Documentos/Proyectos/tuproyecto-box/
cd tuproyecto-box
vagrant up
```
Durante el proceso el asistente te guiará para completar una instalación full stack.

## 📁 Estructura del Proyecto
```
text
├── stacks/             # Stacks específicos
│   ├── dependencies/       # Dependencias, servidores y lenguajes
│   │   ├── amp/                # Web server Apache, MySQL Y PHP
│   │   ├── alone/               # Scripts para instalación por separado
│   │   │   ├── apache              # Solo Apache
│   │   │   ├── mysql               # Solo MySQL
│   │   │   └── php/                # Solo PHP
│   ├── wordpress/          # Stack para WordPress
│   │   ├── bash/               # Scripts de instalación
│   │   └── vagrant/            # Configuración Vagrant
│   └── laravel/            # Stack para Laravel
│   │   ├── bash/               # Scripts de instalación
│   │   └── vagrant/            # Configuración Vagrant`
├── templates/          # Máquinas virtuales SO y SO+Stack
│   ├── vagrant/            # Vagrant Files
│   └── yaml/               # Yaml Files
└── docs/               # Documentación adicional
```

## Versión de Desarrollo
### ATENCIÓN: Este es un proyecto en desarrollo, aun no es estable.
