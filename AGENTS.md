# keylogger-server

Servidor FastAPI para captura de teclas con WebSocket y cifrado AES-256.

## Stack

- **Python 3.11** con **FastAPI**
- **WebSocket** para comunicación en tiempo real
- **Cifrado AES-256-CBC** para transmisión segura
- Interfaz web de monitoreo en tiempo real

## CI/CD

El workflow de GitHub Actions (`deploy.yml`) se encarga de:

1. Build de la imagen Docker
2. Push a Docker Hub (`arturoalvarez/keylogger-server:latest`)

## Uso local

```bash
# Instalar dependencias
pip install -r requirements.txt

# Ejecutar servidor
python server.py

# O con uvicorn directamente
uvicorn server:app --host 0.0.0.0 --port 8000
```

## Docker

```bash
# Build
docker build -t arturoalvarez/keylogger-server:latest .

# Run
docker run -d -p 8000:8000 --name keylogger-server arturoalvarez/keylogger-server:latest
```

## Endpoints

- `GET /` — Interfaz web de monitoreo
- `GET /health` — Health check
- `WS /ws` — WebSocket para conexión de clientes
