/**
 * @file main.c
 * @author krilin
 * @date 2026-08-16
 * @brief Main function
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
#define _XTAL_FREQ 4000000
int main(){
    
    CMCON = 0X07; //Desactica comparadores, RA0-RA3 
    TRISA3=1; //Se activa mi pin RA3 como entrada
    TRISA1=0; //Se activa mi pin RA1 como salida
    int contador=0; //Se usa un contador para que cunete los pulsos
    RA1=0; //Mi Led inicia apagado
    while(1) {
        if(RA3==1){ //Si mi boton se acciona
            __delay_ms(20); //Para evitar el debounce
            contador++; //Mi contador se activa suamando +1
            if(contador==2){ //Si mi contador es igual a dos
                contador=0;  //Mi contrador vuelve a 0
            }
            while(RA3 == 1){

            }
        } 
        if(contador==1){
            RA1=1; //Encender led
        }
        else{
            RA1=0; //Apagar led  
        }
    }
    return 0;
}
