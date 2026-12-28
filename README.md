# FSS — Flight Safety System

**Real-Time Systems · Ada · C · Ravenscar · Raspberry Pi · SysML**

An academic flight-safety demonstrator developed for the Real-Time Systems course at ETSISI, Universidad Politécnica de Madrid (UPM). It models a simplified aircraft environment and illustrates concurrent task design, shared-state synchronisation, real-time scheduling and hardware/software integration.

> Educational laboratory prototype only. Not certified or intended for use in real aircraft or safety-critical operations.

<p align="center">
  <img src="3-Implementacion/Process_Map_FSS.png" alt="FSS process map showing tasks and shared resources" width="850">
</p>

## System overview

The project models flight monitoring, automatic/manual mode selection, simulated obstacle detection, speed and altitude supervision, and status display. It contains both a SPARC/ORK laboratory simulation variant and a Raspberry Pi/Rasp-Ex laboratory variant.

## Technical design

- Ada concurrent tasks and protected objects for coordinating shared data.
- Periodic and event-driven activities, with priority-based scheduling.
- Ravenscar profile and ceiling locking in the ORK variant.
- SysML block and sequence diagrams developed in Enterprise Architect.
- Response-time analysis (RTA), test scenarios, execution logs and requirements traceability.
- C device interfaces and Ada bindings in the Raspberry Pi variant.

### System block diagram

<p align="center">
  <img src="2-D_Bloques/BDD%20Sistema%20de%20control%20de%20vuelo.jpg" alt="SysML block definition diagram" width="850">
</p>

### Hardware platform

<p align="center">
  <img src="9-%20G1-str-DanielRodriguez/Hardware%20images/Rasp-EX.jpg" alt="Rasp-Ex laboratory hardware overview" width="400">
  <img src="9-%20G1-str-DanielRodriguez/Hardware%20images/RASPEX%20v02%20board.jpg" alt="Rasp-Ex board diagram" width="350">
</p>

<p align="center">
  <img src="9-%20G1-str-DanielRodriguez/Hardware%20images/Board.jpg" alt="Laboratory board views" width="650">
</p>

These hardware illustrations are included in the original academic materials; they are not evidence of certification or deployment on an aircraft.

## Repository structure

| Directory | Contents |
| --- | --- |
| `1-Especificacion/` | System specification |
| `2-D_Bloques/` | SysML block definition diagram |
| `3-Implementacion/` | Process map and recorded execution output |
| `4-Testing/` | Test scenarios and Ada test data |
| `5-D_Secuencia/` | Detailed sequence diagrams |
| `6-Analisis_TR/` | Response-time analysis report and task-set file |
| `7-Trazabilidad/` | Requirements traceability matrix |
| `8-Aclaraciones/` | Specification clarifications |
| `9- G1-str-DanielRodriguez/` | C/Ada exercises and Raspberry Pi variant |
| `Anexo1-Enterprise/` | Editable Enterprise Architect model (`.qea`) |
| `Anexo2-Codigo_Fuente/` | SPARC/ORK simulation source |

## Source code and validation

- [Simulation source (FSS-v2)](Anexo2-Codigo_Fuente/str-2627/Modulo_1/FSS-v2/): Ada source, protected objects, tasks, simulated devices and a Makefile targeting the SPARC/ORK toolchain.
- [Raspberry Pi source (FSS-rpi)](9-%20G1-str-DanielRodriguez/FSS-rpi/): Ada and C sources; the Makefile references GNAT, GCC and WiringPi.
- [Test scenarios](4-Testing/) and [execution logs](3-Implementacion/Volcado%20de%20la%20salida/) document the academic verification process.
- [Timing analysis](6-Analisis_TR/) contains the analysis report and the `FSS_Final.tsf` task-set model.
- [Sequence diagrams](5-D_Secuencia/) and [requirements traceability](7-Trazabilidad/) describe the design and its relation to the specification.

The two variants rely on different course-specific toolchains and device interfaces. They are not standalone Windows applications. The original source and supporting documents are retained for academic review; no independent timing or safety validation is claimed here.

## Academic context

- Degree: Computer Engineering — ETSISI, Universidad Politécnica de Madrid.
- Course: Real-Time Systems (Sistemas de Tiempo Real).
- Academic team project and individual laboratory material; repository presented as part of Daniel Rodríguez de Nóbrega's portfolio. Original contributors and teaching material authors retain their attribution.

No new open-source licence is asserted for the supplied materials.
