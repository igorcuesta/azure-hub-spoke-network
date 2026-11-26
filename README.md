# Azure Hub-and-Spoke Network as Code

Proyecto de portfolio para el rol de **Cloud Network Engineer**: una red empresarial simulada en Azure,
desplegada y gestionada íntegramente como código.

**Stack:** Azure · Terraform · Ansible · Docker · Kubernetes · Python · Bash · GitHub Actions

## Arquitectura objetivo

```
                    ┌─────────────────────────┐
                    │   VNet HUB 10.0.0.0/16  │
                    │  - Bastion / jump host  │
                    │  - NVA (router Linux)   │
                    └───────┬─────────┬───────┘
                   peering  │         │  peering
          ┌─────────────────┘         └─────────────────┐
┌─────────┴──────────────┐              ┌───────────────┴────────┐
│ VNet SPOKE-PROD        │              │ VNet SPOKE-DEV         │
│ 10.1.0.0/16            │              │ 10.2.0.0/16            │
│ - App en Kubernetes    │              │ - Entorno de pruebas   │
└────────────────────────┘              └────────────────────────┘
```

Todo el tráfico entre spokes pasa por el hub (rutas definidas por usuario + NSGs).

## Hoja de ruta

| Fase | Contenido | Estado |
|------|-----------|--------|
| 1 | Entorno local: WSL, Git, Bash, GitHub | ⏳ En curso |
| 2 | Red en Azure con Terraform (VNets, peering, NSG, UDR) | ⬜ |
| 3 | Configuración de VMs con Ansible (NVA, hardening) | ⬜ |
| 4 | App en Python dentro de Docker | ⬜ |
| 5 | Kubernetes en local (kind) | ⬜ |
| 6 | CI/CD con GitHub Actions + auditoría de NSG en Python | ⬜ |

## Coste

El proyecto está diseñado para **coste 0**:
- Todo lo que se pueda se practica en local (Docker, Kubernetes con kind, Ansible).
- En Azure solo se usan recursos gratuitos (VNets, peering en la misma región a bajo volumen, NSGs,
  tablas de rutas) o incluidos en la cuenta gratuita (VM B1s).
- Se evitan servicios de pago (Azure Firewall, VPN Gateway, AKS con nodos permanentes).
- Alerta de presupuesto a 1 € y `terraform destroy` al terminar cada sesión.

## Estructura

```
docs/        Guías y apuntes de cada fase
terraform/   Infraestructura de red en Azure
ansible/     Configuración de máquinas
app/         Aplicación de ejemplo (Python + Docker)
k8s/         Manifiestos de Kubernetes
scripts/     Utilidades en Bash y Python
```
