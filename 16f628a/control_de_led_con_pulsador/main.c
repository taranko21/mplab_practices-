/**
 * @file main.c
 * @author krilin
 * @date 2026-08-20
 * @brief Main function
 */


// CONFIG
#pragma config FOSC = XT        // Oscillator Selection bits (XT oscillator: Crystal/resonator on RA6/OSC2/CLKOUT and RA7/OSC1/CLKIN)
#pragma config WDTE = OFF       // Watchdog Timer Enable bit (WDT disabled)
#pragma config PWRTE = OFF      // Power-up Timer Enable bit (PWRT disabled)
#pragma config MCLRE = OFF      // RA5/MCLR/VPP Pin Function Select bit (RA5/MCLR/VPP pin function is digital input, MCLR internally tied to VDD)
#pragma config BOREN = OFF      // Brown-out Detect Enable bit (BOD disabled)
#pragma config LVP = OFF        // Low-Voltage Programming Enable bit (RB4/PGM pin has digital I/O function, HV on MCLR must be used for programming)
#pragma config CPD = OFF        // Data EE Memory Code Protection bit (Data memory code protection off)
#pragma config CP = OFF         // Flash Program Memory Code Protection bit (Code protection off)

#include <xc.h>
#define _XTAL_FREQ 4000000

//Declaracion de funciones
void slow_blinking();
void medium_blinking();
void faster_blinking();

int main(){

    // Add your code here and press Ctrl + Shift + B to build
    int contador = 0;
    while(1) {
        CMCON = 0X07;
        TRISA0 =1;
        TRISA1 = 0;
        if(RA0 == 1){
           contador++;
           switch (contador) {
            case 1:
                slow_blinking();
                break;
           case 2:
                medium_blinking();
                break;
            case 3:
                faster_blinking();
                break;
            default:
                contador = 0;
                RA1 = 0;
                break;
           }
        }        
    }

    return 0;
}

//Funciones para que el manejor del led.
void slow_blinking(){
    __delay_ms(3000);
        RA1 = 1;
    __delay_ms(3000);
        RA1 = 0;
}

void medium_blinking(){
    __delay_ms(500);
        RA1 = 1;
    __delay_ms(500);
        RA1 = 0;
}

void faster_blinking(){
    __delay_ms(100);
        RA1 = 1;
    __delay_ms(100);
        RA1 = 0;
}
