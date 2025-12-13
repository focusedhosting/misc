# 🚀 Instalador Automatizado de WordPress

Script en **Bash** para desplegar una instalación funcional de **WordPress** en cuestión de minutos.  
Automatiza la instalación de dependencias, configuración de base de datos, descarga de WordPress y creación del archivo `wp-config.php`, completando además la instalación mediante **WP-CLI** sin intervención manual.

---

## 🧩 Características

- Instalación automática de **Apache**, **MySQL/MariaDB**, **PHP** y extensiones necesarias.  
- Creación de base de datos y usuario con permisos adecuados.  
- Descarga y configuración de WordPress de forma desatendida.  
- Generación automática de claves y salts de seguridad.  
- Instalación completa con **WP-CLI** (sin navegador).  
- Compatible con **Debian/Ubuntu** y **CentOS/RHEL**.

---

## ⚙️ Requisitos

- Sistema operativo Linux (Debian/Ubuntu o CentOS/RHEL).  
- Acceso con privilegios **root** o **sudo**.  
- Conexión a Internet para descargar dependencias y WordPress.

---

## 🚧 Uso básico

```bash
sudo bash install-wp.sh
```