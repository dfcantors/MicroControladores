;Primera sección
include P18F4550.inc
    
;Segunda sección
CONFIG FOSC=EC_EC		    ; Se usa reloj interno del micro 
CONFIG WDT=OFF			    ; Evita reinicio en el micro
CONFIG LVP=OFF			    ; Revisar! Afecta programación con PICK 

     
;Tercera sección   
    
;Cuarta sección
    clrf TRISD			    ; Para que el D sea salida 
       
    ;----------------------------- PUNTOS DE ANÁLISIS	------------------------
    
;    ;Usando un pin del microcontrolador conectado por medio de resistencia al ánodo del rojo en el led RGB,
;    ;se hará prender y apagar este led en un ciclo infinito, por medio del código dado en la sesión de
;    ;laboratorio.
;    
;    RojoInf
;	call Rojo
;	clrf LATD
;	goto RojoInf
;    
;    ;Con respecto al algoritmo anterior se debe hacer el cambio en el programa para prender y apagar el led
;    ;verde, sin hacer ningún cambio al montaje.
;    
;    VerdeInf
;	call Verde
;	clrf LATD
;	goto VerdeInf
;    
;    ;Seguido se debe hacer el cambio en el programa para prender y apagar el led azul, sin hacer ningún cambio
;    ;al montaje.
;    
;    AzulInf
;	call Azul
;	clrf LATD
;	goto AzulInf
;    
;    ;A continuación, se debe modificar el programa para realizar la siguiente transición de colores en el led
;    ;RGB de forma cíclica: Negro, Azul, Cyan, Verde, Amarillo, Blanco, Magenta y Rojo
;    CicloColor
;	call Negro
;	call Azul
;	call Cyan
;	call Verde
;	call Amarillo
;	call Blanco
;	call Magenta
;	call Rojo
;	goto CicloColor
    
    ;Implemente un interruptor que externamente al algoritmo cuando esté cerrado pause el
    ;programa inmediatamente, y cuando este abierto vuelva a funcionar.
    Inicio
    
  
    ;-----------------------------  COLORES ------------------------------------
    Rojo
    	movlw b'0001'
	movwf LATD
	
    Verde
	movlw b'0010'
	movwf LATD
		
    Azul
	movlw b'0100'
	movwf LATD
	
    Negro
	clrf LATD
	
    Cyan
	movlw b'0110'
	movwf LATD
	
    Amarillo
	movlw b'0011'
	movwf LATD 
	
    Blanco
	setf LATD
	
    Magenta
	movlw b'0101'
	movwf LATD
	
    goto Inicio
end