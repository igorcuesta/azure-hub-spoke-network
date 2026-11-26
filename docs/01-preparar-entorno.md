# Fase 1 — Preparar el entorno (gratis)

En el mundo cloud casi todo se hace desde Linux, así que trabajaremos dentro de **WSL**
(Linux real dentro de Windows). Ansible, por ejemplo, no funciona en Windows nativo.

## 1. Instalar WSL con Ubuntu
PowerShell **como administrador**:
```powershell
wsl --install -d Ubuntu
```
Reinicia el PC. Al abrir "Ubuntu" te pedirá crear un usuario y contraseña de Linux.

## 2. Instalar VS Code (editor)
```powershell
winget install Microsoft.VisualStudioCode
```
Dentro de VS Code instala la extensión **WSL** (y más adelante: HashiCorp Terraform, Python, Docker).

## 3. Herramientas dentro de Ubuntu
```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl unzip python3 python3-pip python3-venv
git --version && python3 --version
```

## 4. Cuenta de GitHub (gratis)
1. Crear cuenta en github.com.
2. Configurar Git en Ubuntu:
```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu-email@ejemplo.com"
ssh-keygen -t ed25519 -C "tu-email@ejemplo.com"
cat ~/.ssh/id_ed25519.pub   # pegar en GitHub > Settings > SSH keys
```

## 5. Siguientes herramientas (las instalaremos al llegar a cada fase)
- Terraform y Azure CLI → fase 2
- Ansible → fase 3
- Docker → fase 4 (Docker Engine dentro de WSL, gratis)
- kubectl + kind → fase 5

## Conceptos a repasar en esta fase
- Navegar en Linux: `ls`, `cd`, `cat`, `grep`, permisos (`chmod`), `sudo`
- Git: `init`, `add`, `commit`, `push`, ramas
- Bash: variables, `if`, bucles `for`
