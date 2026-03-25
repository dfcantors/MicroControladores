;Primera sección
include P18F4550.inc
    
;Segunda sección
CONFIG FOSC=EC_EC		    ; Se usa reloj interno del micro 
CONFIG WDT=OFF			    ; Evita reinicio en el micro
CONFIG LVP=OFF			    ; Revisar! Afecta programación con PICK
CONFIG PBADEN=OFF		    ; Se desactivan las funciones Analogicas del puert B	
    
;Segunda sección    
    
;Tercera sección

    aux1 equ 0h
    aux2 equ 1h
    aux3 equ 1h
 
;Cuarta sección
 
    setf TRISC	;todos quedan como entradas,para cambiar el conteo y pausar
    clrf TRISB	;dejamos todos los puertos como salidas
    clrf LATB	
    clrf TRISD	;EN el D esta el led RGB
    clrf LATD
    
    
    ;No pueden usarse interrupciones!!!!!!!!!!
   
    ;C0 <---- Define modo de conteo (1-6 ó 6-1)
    ;C1<---- Pausa el código
    ;C2 <----Reinicia el conteo
    
    
    Inicio
    
     ;-----------GFEDCBA------------------------------------------------
    UNO
	movlw b'0000110'	
	movwf LATB
	movlw b'0101'		;Magenta
	movwf LATD
	
	btfsc PORTC,2
	call Reinicio
	
	btfsc PORTC,1		;Pausa 5 segundos cuando C1=1
	call Retardo
	
	btfss PORTC,0		;Ve si el valor del puerto C0 es 0
	goto DOS
	
	btfsc PORTC,0		;Ve si el valor del puerto C0 es 1 
	goto SEIS 
	
	
    DOS
	movlw b'1011011'
	movwf LATB
	movlw b'0100'		;Azul
	movwf LATD
	
	btfsc PORTC,2
	call Reinicio
	
	btfsc PORTC,1
	call Retardo

	btfss PORTC,0
	goto TRES
	
	btfsc PORTC,0 
	goto UNO 
	
	
    TRES
	movlw b'1001111'
	movwf LATB
	movlw b'0110'		 ;Cyan
	movwf LATD
	
	btfsc PORTC,2
	call Reinicio
	
	btfsc PORTC,1
	call Retardo
	
	btfss PORTC,0
	goto CUATRO
	
	btfsc PORTC,0 
	goto DOS
	
	
    CUATRO
	movlw b'1100110'
	movwf LATB
	movlw b'0010'		;Verde
	movwf LATD			    
	
	btfsc PORTC,2
	call Reinicio
	
	btfsc PORTC,1
	call Retardo
	
	btfss PORTC,0
	goto CINCO
	
	btfsc PORTC,0 
	goto TRES
	
    CINCO 
    	movlw b'1101101'
	movwf LATB
	movlw b'0011'		;Amarillo
	movwf LATD			    
	
	btfsc PORTC,2
	call Reinicio
	
	btfsc PORTC,1
	call Retardo
	
	btfss PORTC,0
	goto SEIS
	
	btfsc PORTC,0 
	goto CUATRO	
	
		
    SEIS
    	movlw b'1111101'
	movwf LATB
	movlw b'0001'		;Rojo
	movwf LATD			    
	
	btfsc PORTC,2
	call Reinicio
	
	btfsc PORTC,1
	call Retardo 
	
	btfss PORTC,0
	goto UNO
	
	btfsc PORTC,0 
	goto CINCO
	
    
    goto  Inicio
    
    
    Reinicio
	clrf LATD	;Negro
	goto UNO
    
    
    ;Para detener el código 5 segundos
    Retardo
	setf LATD	;Blanco
	movlw .248
	movwf aux1
	movlw .247
	movwf aux2
	movlw .27
	movwf aux3
    
    AuxRetardo
	decfsz aux1,f
	goto AuxRetardo
	movlw .248
	movwf aux1
	decfsz aux2,f
	goto AuxRetardo
	movlw .247
	movwf aux2
	decfsz aux3,f
	goto AuxRetardo
    return
end