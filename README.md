# 📡 Utilidad AirPort (Web Edition)

[Documentación oficial de Apple AirPort](https://support.apple.com/es-es/HT208084)

Recreación web fiel de la clásica aplicación **Utilidad AirPort** (AirPort Utility de Apple OS X) desarrollada en **Bun** y **Python** para ejecutarse en el navegador en `http://localhost:3000`. Incluye escaneo mDNS/Bonjour en vivo de estaciones base físicas, control y gestión de hardware real mediante el protocolo nativo **ACP** (puerto `5009`), telemetría de clientes conectados en tiempo real, configuración persistente de modo puente en NetBSD, telemetría exacta de almacenamiento USB (**AirDisk**), apagado físico de radio Wi-Fi, utilidades avanzadas en NetBSD (`neofetch`, `arch`, automontaje HFS+) y visualización diagnóstica oficial de Apple.

---

## 1. 🚀 Inicio rápido

Instalá las dependencias y ejecutá el servidor:

```bash
bun install
bun start
```

Abrí tu navegador web e ingresá a:
```text
http://localhost:3000
```

---

## 2. 🌟 Características principales

| Módulo | Descripción |
| :--- | :--- |
| **Monitoreo de clientes en tiempo real** | Detección continua de dispositivos inalámbricos y cableados vía ACP (`raSL` y `dhSL`) combinada con resolución ARP y DNS inverso local, identificación de fabricante por OUI de MAC, calidad de señal RSSI y tasa de transferencia en vivo. |
| **Pestaña Red interactiva y Modo Puente por Hardware** | Selector reactivo de modos de router (Desactivado / Modo Puente, DHCP y NAT, y Sólo DHCP). Al seleccionar Modo Puente, se reconfiguran las interfaces de red (`bridge0`), se desactivan demonios DHCP/NAT-PMP y se garantiza persistencia en `/mnt/Flash/rc.local`. |
| **Control de hardware físico (ACP)** | Comunicación nativa por socket TCP en el puerto `5009` para leer y aplicar configuraciones directamente en el router Apple AirPort, con mapeo dinámico de canales 2.4 GHz y 5 GHz (incluyendo DFS), control de selección automática (`raCA`), SSID 5 GHz independiente y cálculo de clave WPA2 PMK (`PBKDF2-SHA1`). |
| **Utilidades de consola en NetBSD** | Scripts adaptados y persistidos en `/mnt/Flash/` para ambos routers: `neofetch` informativo con logo ASCII de Apple y telemetría de cooler/sensores, y comando `arch` para consulta de arquitectura de CPU. |
| **Automontaje persistente de AirDisk USB** | Detección automática y montaje de pendrives en formato Apple HFS+ (`/Volumes/Kingston` y `/Volumes/dk0`) con soporte para compartir en red (SMB y AFP). |
| **Acceso SSH simplificado** | Configuración de claves y perfiles para ingresar directamente con `ssh AramisAirPort5Gen` o `ssh AramisAirPort2Gen` sin contraseñas ni parámetros `-o`. |
| **Apagado real de radio Wi-Fi** | Desactivación física de la emisión de radio modificando el diccionario binario `WiFi.radios[0]` (`raWM = 0`) y recarga inmediata con `acRI`. |
| **Telemetría exacta de AirDisk (MaSt)** | Lectura en vivo de particiones HFS+, gigabytes usados, gigabytes libres y barra de porcentaje real de ocupación de discos USB conectados. |
| **Telemetría WAN de Internet** | Pop-up informativo con IP pública real, puerta de enlace, DNS primario/secundario, ubicación geográfica (ciudad/país) y nombre de ISP. |
| **Lápiz de edición directa** | Acceso rápido a configuración mediante botón vectorial en cada estación base y ventana de edición ampliada (860px). |
| **Barra unificada OS X y ventana panorámica** | Fusión de barra de título y herramientas en un solo bloque con ancho ampliado a 1320px y botón de reinicio en cabecera de pop-up. |
| **Pestaña de clientes conectados** | Nueva sección en la ventana de configuración con tabla detallada de dispositivos (Host, IP, MAC y calidad de señal). |
| **Reconocimiento inteligente de modelos e imágenes** | Catálogo canónico de Apple (`syAP` 3 a 120 y `_device-info`) con asignación dinámica de imágenes (Torre AC, Plana N, Time Capsule, Express y UFO) y selector manual. |
| **Topología interactiva** | Visualización fiel con líneas blancas estilo Apple conectando Internet con estaciones base principales y secundarias en paralelo. |
| **Escaneo en vivo (mDNS/Bonjour)** | Descubrimiento multicast en tiempo real (`224.0.0.251:5353`) y actualización periódica automática de nombres, SSIDs y estados de red. |
| **Seguridad y autenticación** | Validación de clave de administración con soporte para autenticación Legacy y SRP. |
| **Avisos y accesibilidad (30s)** | Notificaciones de error de alto contraste visibles durante 30 segundos con botón de cierre manual y tipografía optimizada (≥15px). |
| **Gráficos originales de Apple** | Iconos y modelos 3D auténticos de estaciones AirPort Extreme, Time Capsule y Express extraídos de las imágenes oficiales. |

---

## 3. 📂 Estructura del proyecto

```text
AirPortUtility/
├── acp/                      # Biblioteca del protocolo de control ACP de Apple
├── acp_control.py            # Controlador CLI para verificar, aplicar cambios y leer discos
├── data/
│   └── devices.json          # Almacén de configuración y estado persistente
├── public/
│   ├── css/
│   │   └── style.css         # Estilos visuales exactos estilo OS X Aqua/Dark (≥15px)
│   ├── images/               # Assets extraídos y convertidos del .dmg oficial
│   ├── js/
│   │   └── app.js            # Lógica reactiva de interfaz, popovers, discos y modales
│   └── index.html            # Interfaz gráfica principal
├── Scripts/
│   ├── activar_ssh.sh        # Script para habilitar/deshabilitar acceso SSH root (dbug=0x3000)
│   ├── configurar_prompts_ssh.sh # Instalador de prompts interactivos y banners de bienvenida
│   └── neofetch_airport.sh   # Utilidad informativa Neofetch para NetBSD evbarm
├── PROCESADORES_AIRPORT.md   # Documentación técnica de CPUs ARM, coma flotante y ABIs
├── reboot.py                 # Script de reinicio físico de hardware vía ACP (acRB)
├── Dockerfile                # Imagen Bun 1 Alpine + Python 3 y pycryptodomex
├── compose.yml               # Orquestación Docker Compose con límites de recursos
├── .dockerignore             # Exclusiones para compilación de imagen Docker
├── package.json              # Configuración y dependencias (v1.9.1)
├── server.js                 # Servidor Express, escáner mDNS y puente con hardware ACP
└── README.md                 # Documentación del proyecto
```

---

## 4. ⚙️ Comandos disponibles

```bash
# Iniciar el servidor web
bun start

# Iniciar en modo desarrollo con recarga automática
bun dev

# Iniciar directamente con Bun
bun server.js

# Consultar telemetría de disco USB físico vía ACP
python3 acp_control.py -a disks -t 172.21.5.133 -p juanmaioli506

# Habilitar acceso root por SSH (puerto 22) en ambos equipos AirPort
./Scripts/activar_ssh.sh

# Deshabilitar acceso SSH en ambos equipos AirPort
./Scripts/activar_ssh.sh --off

# Conectar a los AirPort directamente por terminal (sin opciones ni password)
ssh AramisAirPort5Gen
ssh AramisAirPort2Gen

# Reiniciar la estación base físicamente
python3 reboot.py -t 172.21.5.133 -p juanmaioli506
```

---

## 5. 🐳 Docker y Docker Compose

Podés compilar y levantar la aplicación en un contenedor con límites de recursos (`0.5` CPU y `512M` de RAM) usando Docker Compose:

```bash
# Compilar la imagen y arrancar el contenedor en segundo plano
docker compose up -d --build

# Ver los logs en vivo
docker compose logs -f

# Detener y eliminar el contenedor
docker compose down
```

La interfaz quedará disponible en `http://localhost:3000` y los datos persistentes se sincronizan automáticamente mediante el volumen `./data`.

> **Nota sobre mDNS/ARP en Linux:** Si necesitás descubrimiento automático Bonjour (`224.0.0.251:5353`) en tu red local desde el contenedor, podés reemplazar `ports` por `network_mode: host` en `compose.yml`.
