# Arquitectura de Computadores – Unidad 6  
## Post-Contenido 2: Modos de Direccionamiento en x86  
**Ingeniería de Sistemas – 2026**

---

## Descripción del laboratorio

Este laboratorio implementa un programa en lenguaje ensamblador NASM (.COM para DOSBox) que demuestra de forma práctica los **cuatro modos de direccionamiento de la arquitectura x86**:

- Inmediato  
- Directo  
- Indirecto por registro  
- Indexado (base + índice + desplazamiento)

El objetivo es analizar cómo cambia la **dirección efectiva (EA)** en cada modo y verificarlo mediante el uso de **DEBUG en DOSBox**.

---

## Archivos del repositorio

- `modos.asm` → código fuente principal (demostración de modos de direccionamiento)
- `modos.com` → ejecutable generado por NASM
- `inv.asm` → versión modificada (recorrido inverso del array)
- `inv.com` → ejecutable de la versión inversa
- `README.md` → documentación del laboratorio
- `/capturas` → evidencias de DEBUG

---

## Compilación y ejecución

### Compilar con NASM
```bash
nasm -f bin modos.asm -o modos.com
nasm -f bin inv.asm -o inv.com

Ejecutar en DOSBox
modos
Abrir en DEBUG
debug modos.com
Modos de direccionamiento implementados
1. Modo Inmediato
Fórmula

No hay dirección efectiva (el dato está dentro de la instrucción)

Ejemplo NASM
MOV AX, 100
MOV BX, 0A5h
ADD CX, 55
AND DX, 00FFh
Observación en DEBUG
El valor aparece dentro del opcode
No hay acceso a memoria adicional

Captura:
capturas/inmediato.png

2. Modo Directo
Fórmula

EA = dirección del símbolo en memoria

Ejemplo NASM
MOV AX, [var_x]
MOV BX, [array]
MOV CX, [nota1]
Observación en DEBUG
La instrucción contiene la dirección fija
Se accede directamente a memoria DS:offset

Captura:
capturas/directo_dump.png

3. Modo Indirecto por Registro
Fórmula

EA = contenido del registro (SI / BX)

Ejemplo NASM
MOV SI, nota1
MOV AX, [SI]

MOV SI, nota2
MOV BX, [SI]
Observación en DEBUG
SI cambia en tiempo de ejecución
La dirección no está fija en la instrucción

Captura:
capturas/indirecto_trace.png

4. Modo Indexado (Base + Índice)
Fórmula

EA = BX + SI + desplazamiento

Ejemplo NASM
MOV BX, array
MOV SI, 4
MOV AX, [BX + SI]
Bucle de suma del array
XOR AX, AX
MOV BX, array
MOV CX, 5
XOR SI, SI

bucle:
ADD AX, [BX + SI]
ADD SI, 2
LOOP bucle
Resultado esperado
AX = 150 (0x0096)

Captura:
capturas/indexado_ax150.png

Tabla resumen de modos
Modo	Fórmula EA	Instrucción NASM	Valor observado
Inmediato	No aplica	MOV AX, 100	100 en registro
Directo	EA = dirección símbolo	MOV AX, [var_x]	0xFFFF / datos memoria
Indirecto	EA = registro	MOV AX, [SI]	85 / 73 / 79
Indexado	EA = BX + SI	MOV AX, [BX+SI]	150 (suma array)

Checkpoints
Checkpoint 1: Dump de memoria

Se verificó el contenido del array y estructura usando:

D DS:100

Se observaron correctamente los valores:

10, 20, 30, 40, 50
nota1 = 85
nota2 = 73

capturas/dump_memoria.png

✔ Checkpoint 2: Modo indirecto con T (trace)

Se ejecutó paso a paso con DEBUG (T) observando:

Cambio de SI
Lectura de memoria [SI]
Resultado en AX

capturas/trace_indirecto.png

✔ Checkpoint 3: Modo indexado

Se verificó:

Suma del array completa
Resultado final AX = 150
Modificación adicional: recorrido inverso en inv.asm

capturas/indexado_final.png

Extensión: recorrido inverso

Se implementó una versión adicional (inv.asm) donde el array es recorrido desde el último elemento al primero usando decremento de SI.

Commit asociado:

feat: recorrido inverso del array

Conclusión

Este laboratorio permitió comprender cómo la arquitectura x86 implementa distintos modos de direccionamiento y cómo cada uno afecta la forma en que la CPU calcula la dirección efectiva de los operandos.

El uso de DEBUG en DOSBox facilitó la verificación directa del comportamiento de los registros y la memoria.
