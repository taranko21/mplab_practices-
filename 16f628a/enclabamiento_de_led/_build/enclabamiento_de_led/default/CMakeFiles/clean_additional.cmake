# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.cmf"
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.hex"
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.hxl"
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.mum"
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.o"
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.sdb"
  "/media/krilinx/Trabajo/programacion/mplab/pic16f628a/enclabamiento_de_led/out/enclabamiento_de_led/default.sym"
  )
endif()
