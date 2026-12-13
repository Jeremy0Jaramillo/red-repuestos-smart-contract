# Red Repuestos – contrato inteligente con Docker

Contrato de demostración en Solidity para la trazabilidad de repuestos y dispositivos electrónicos. Usa Hardhat 2, Solidity 0.8.24 y Node.js 20.

## Funcionalidad
- El propietario autoriza o revoca participantes.
- Los participantes autorizados registran repuestos mediante un identificador `bytes32`.
- Los participantes agregan eventos como `TRANSFERENCIA`, `INSPECCION` o `VERIFICACION`.
- Se conserva un hash de evidencia y se consulta el historial.
- Se puede desactivar un repuesto.

Esto es un ejemplo basado en mi caso de estudio. Los documentos y datos personales permanecen fuera de la cadena.

## Estructura
`contracts/SparePartsTraceability.sol` – contrato || `test/` – pruebas || `scripts/deploy.js` – despliegue local || `Dockerfile` – entorno reproducible.

## Imagen Docker y comandos para reproducir

Repositorio público:
https://hub.docker.com/r/jeremy0jaramillo/red-repuestos-contract

Descargar imagen:
docker pull jeremy0jaramillo/red-repuestos-contract:1.0.0

Ejecutar contenedor:
docker run --rm jeremy0jaramillo/red-repuestos-contract:1.0.0


## Evidencias:
### 1. Captura del `docker build` exitoso.
<img width="930" height="855" alt="Screenshot 2026-12-13 162338" src="https://github.com/user-attachments/assets/15e5ed82-1754-40d6-b2ed-cd6b58703745" />

### 2. Captura del `docker run` con las cuatro pruebas aprobadas.
<img width="920" height="433" alt="Screenshot 2026-12-13 162350" src="https://github.com/user-attachments/assets/46d88f2b-a05e-4447-bdf0-a49e7ff49a96" />

### 3. Repositorio público Docker Hub.
<img width="1852" height="687" alt="Screenshot 2026-12-13 170435" src="https://github.com/user-attachments/assets/d8d8d77b-18f9-4552-8d85-0e9627943aee" />

### 4. Captura de `docker pull` satisfactorio.
<img width="1102" height="322" alt="Screenshot 2026-12-13 170535" src="https://github.com/user-attachments/assets/b5941dd9-a0a7-4bf8-8b27-ead1e2c91cf4" />


