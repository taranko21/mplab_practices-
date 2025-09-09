/* 
 * File:   main.c
 * Author: Usuario
 *
 * Created on September 5, 2025, 4:18 PM
 */


// PIC16F628A Configuration Bit Settings

// 'C' source line config statements

// CONFIG
#pragma config FOSC = XT        // Oscillator Selection bits (XT oscillator: Crystal/resonator on RA6/OSC2/CLKOUT and RA7/OSC1/CLKIN)
#pragma config WDTE = OFF       // Watchdog Timer Enable bit (WDT disabled)
#pragma config PWRTE = OFF      // Power-up Timer Enable bit (PWRT disabled)
#pragma config MCLRE = OFF      // RA5/MCLR/VPP Pin Function Select bit (RA5/MCLR/VPP pin function is digital input, MCLR internally tied to VDD)
#pragma config BOREN = OFF      // Brown-out Detect Enable bit (BOD disabled)
#pragma config LVP = OFF        // Low-Voltage Programming Enable bit (RB4/PGM pin has digital I/O function, HV on MCLR must be used for programming)
#pragma config CPD = OFF        // Data EE Memory Code Protection bit (Data memory code protection off)
#pragma config CP = OFF         // Flash Program Memory Code Protection bit (Code protection off)

// #pragma config statements should precede project file includes.
// Use project enums instead of #define for ON and OFF.

#include <xc.h>
#include <stdio.h>
#include <stdlib.h>
#define _XTAL_FREQ 4000000
/*
 * 
 */
int main(int argc, char** argv) {

CMCON = 0x07;  // Deshabilita comparadores y hace RA0..RA3 digitales
    
    // Configuración
TRISAbits.TRISA0 = 1;   // RA0 entrada
TRISBbits.TRISB1 = 0;   // RB0 salida

while(1){
    if (PORTAbits.RA0 == 1) {   // Leo el estado físico del botón
    PORTBbits.RB1 = 1;     // Escribo en la salida para encender LED
} else {
      PORTBbits.RB1 = 0;       // Apago LED
}
}


return (EXIT_SUCCESS);
}

