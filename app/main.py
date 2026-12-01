"""
netinfo-api: API mínima con temática de redes.

Responde con datos de red del contenedor/servidor que atiende la petición.
En las fases 3 y 5 la usaremos para comprobar la segmentación entre spokes:
si desde dev consigues llegar a prod, verás aquí quién te ha respondido.
"""

import os
import socket
from datetime import datetime, timezone

from fastapi import FastAPI, Request

app = FastAPI(title="netinfo-api", version="1.0.0")

ENTORNO = os.getenv("ENTORNO", "local")


def ip_local() -> str:
    """IP de la interfaz por la que saldría el tráfico (no envía nada)."""
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as s:
        try:
            s.connect(("10.255.255.255", 1))
            return s.getsockname()[0]
        except OSError:
            return "127.0.0.1"


@app.get("/")
def info(request: Request) -> dict:
    """Quién soy y quién me llama."""
    return {
        "servicio": "netinfo-api",
        "entorno": ENTORNO,
        "hostname": socket.gethostname(),
        "ip_servidor": ip_local(),
        "ip_cliente": request.client.host if request.client else None,
        "hora_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
    }


@app.get("/health")
def health() -> dict:
    """Comprobación de salud (la usan Docker, Kubernetes y los balanceadores)."""
    return {"estado": "ok"}


@app.get("/resolve/{nombre}")
def resolve(nombre: str) -> dict:
    """Resolución DNS desde dentro del contenedor, útil para depurar."""
    try:
        ips = sorted({info[4][0] for info in socket.getaddrinfo(nombre, None)})
        return {"nombre": nombre, "ips": ips}
    except socket.gaierror as e:
        return {"nombre": nombre, "error": str(e)}
