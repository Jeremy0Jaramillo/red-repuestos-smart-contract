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
`contracts/SparePartsTraceability.sol` – contrato; `test/` – pruebas; `scripts/deploy.js` – despliegue local; `Dockerfile` – entorno reproducible.

## Imagen Docker

Repositorio público:
https://hub.docker.com/r/jeremy0jaramillo/red-repuestos-contract

Descargar imagen:
docker pull jeremy0jaramillo/red-repuestos-contract:1.0.0

Ejecutar contenedor:
docker run --rm jeremy0jaramillo/red-repuestos-contract:1.0.0


## Evidencias:
1. Captura del `docker build` exitoso.

2. Captura del `docker run` con las cuatro pruebas aprobadas.

3. Repositorio GitHub público con Dockerfile, contrato, pruebas, package-lock y README.

4. Repositorio público Docker Hub y etiqueta `1.0.0`.

5. Captura de `docker pull` satisfactorio.


