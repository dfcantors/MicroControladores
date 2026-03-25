;Primera sección
include P18F4550.inc
    
;Segunda sección    
    
;Tercera sección
    var1 equ 0h
    aux1 equ .1
    aux2 equ .2
    aux3 equ .3
    aux4 equ .4
    aux5 equ .5
;Cuarta sección

;1 Realice un programa que cargue el valor de 9 a una variable
;creada previamente de nombre ?var1?,
   clrf var1	    ;var1 <- 0
   movlw .9	    ;w <- 9
   movwf var1	    ;var1 <- w
   
;2 Luego compruebe experimentalmente cual es el
;valor más grande que puede cargar a esta variable.
   clrf var1	    ;var1 <- 0
   movlw .255	    ;w <- 255
   movwf var1	    ;var1 <- w
   movlw .300	    ;w <- 300
   movwf var1	    ;var1 <- w

;3 Sumar 3 a la variable aux1 cargada previamente con el valor de 7.
   clrf aux1	    ;aux1 <- 0
   movlw .7	    ;w <- 7 
   movwf aux1	    ;Se carga aux1 con 7
   
   movf aux1,w	    ;w <- aux1
   addlw .3	    ;w <- w+3
   movwf aux1	    ;aux1 <- w

;4 Sumar las variables aux1 y aux2 previamente cargadas con los valores de 8 y 10
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <-0
   movlw .8	    ;w <-8
   movwf aux1	    ;aux1 <- w
   
   movlw .10	    ;w <- 10
   movwf aux2	    ;aux2 <- w
   
   addwf aux1,w	    ;w <- w+aux1 
   
;5 Restar a la constante 9 la variable aux1 cargada previamente con el valor de 5.
   clrf aux1	    ;aux1 <- 0
   movlw .5	    ;w <- 5
   movwf aux1	    ;aux1 <- w
   
   sublw .9	    ;w <- l-w
   movwf aux1	    ;aux1 <- w

;6 Restar la variable aux1 a la variable aux2 previamente cargadas con los valores de 6 y 4 
;respectivamente
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <- 0 
   
   movlw .4	    ;w <- 4
   movwf aux2	    ;aux2 <- w
   
   movlw .6	    ;w <- 6
   movwf aux1	    ;aux1 <- w
 
   subwf aux2,f	    ;aux2 <- aux2-w
   negf aux2	    ;aux2 <- comp2(aux2)
   
;7 Realizar el complemento a 1 de la variable aux1 cargada previamente con el valor de 12.
   clrf aux1	    ;aux1 <- 0
   movlw .12	    ;w <- 12
   movwf aux1	    ;aux1 <- w
   comf aux1,1	    ;aux1 <- not(aux1)
   
;8 Realizar el complemento a 2 de la variable aux1 cargada previamente con el valor de 12.
   clrf aux1
   movlw .12	    ;w <- 12
   movwf aux1	    ;aux1 <- w
   negf aux1	    ;aux1 <- comp2(aux1)
   
;9 Realizar la O lógica ?bitwise? entre el valor de 7 y la variable aux1 cargada previamente con 
;el valor de 35.
   clrf aux1	    ;aux1 <- 0
   movlw .35	    ;w <- 35
   movwf aux1	    ;aux1 <- w
   iorlw .7	    ;w <- w ior 7
   
;10 Realizar la O lógica ?bitwise? entre las variables aux1 y aux2 cargadas previamente con los 
;valores de 20 y 56 respectivamente.
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <- 0
   movlw .20	    ;w <- 20
   movwf aux1	    ;aux1 <- w
   movlw .56	    ;w <- 56
   movwf aux2	    ;aux2 <- w
   
   movf aux2	    ;w <- aux2
   iorwf aux1,w	    ;w <- w ior aux1
   
;11 Realizar la Y lógica ?bitwise? entre el valor de 15 y la variable aux1 cargada previamente con 
;el valor de 62
   clrf aux1	    ;aux1 <- 0
   movlw .62	    ;w <- 62
   movwf aux1	    ;aux1 <- w
   
   andlw .15	    ;w <- w and 15
   
   movwf aux1	    ;aux1 <- w
   
;12 Realizar la Y lógica ?bitwise? entre las variables aux1 y aux2 cargadas previamente con los 
;valores de 100 y 45 respectivamente.
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <- 0
   
   movlw .100	    ;w <- 100
   movwf aux1	    ;aux1 <- w
   movlw .45	    ;w <- 45
   movwf aux2	    ;aux2 <- w
   
   andwf aux1, f    ;aux1 <- w and aux1
   
;13 Realizar la O lógica exclusiva ?bitwise? entre el valor de 1 y la variable aux1 cargada 
;previamente con el valor de 120
   clrf aux1	    ;aux1 <- 0
   
   movlw .120	    ;w <- 120
   movwf aux1	    ;aux1 <- w
   
   xorlw .1	    ;w <- w xor 1
   movwf aux1	    ;aux1 <- w

;14 Realizar la O lógica exclusiva ?bitwise? entre las variables aux1 y aux2 cargadas previamente 
;con los valores de 17 y 90 respectivamente
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <- 0
   
   movlw .17	    ;w <- 17
   movwf aux1	    ;aux1 <- w
   movlw .90	    ;w <- 90
   movwf aux2	    ;aux2 <- w
   
   xorwf aux1, 1    ;aux1 <- w xor aux1

;15 Seguido se debe realizar la siguiente operación, con aux1, aux2 y aux3 previamente 
;cargadas con 25, 40 y 103 respectivamente:
;	    aux4 <- (aux1 OR aux2)AND(aux3 XOR 0xD0)
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <- 0
   clrf aux3	    ;aux3 <-0
   clrf aux4	    ;aux4 <- 0
   
   movlw .25	    ;w <- 25
   movwf aux1	    ;aux1 <- w
   movlw .40	    ;w <- 40
   movwf aux2	    ;aux2 <- w
   movlw .103	    ;w <- 103
   movwf aux3	    ;aux3 <- w
   
   movf aux1, w	    ;w <- aux1
   iorwf aux2, 1    ;aux2 <- aux2 ior w
   movf aux3, 0	    ;aux3 <- w
   xorlw 0xD0	    ;w <- w xor 0xD0
    
   andwf aux2,1	    ;aux2 <- aux2 and w
   movff aux2, aux4 ;aux4 <- aux2

;16 Finalmente se debe realizar la siguiente operación, con aux1, aux2 y aux3 previamente 
;cargadas con 18, 60 y 16 respectivamente
;	aux4 <- (aux1 + aux2) - (aux3 - 0b11010)
   
   
   
   clrf aux1	    ;aux1 <- 0
   clrf aux2	    ;aux2 <- 0
   clrf aux3	    ;aux3 <- 0
   clrf aux4	    ;aux4 <- 0
   clrf aux5	    ;aux5 <- 0
   
   movlw .18	    ;w <- 18
   movwf aux1	    ;aux1 <- w
   movlw .60	    ;w <- 60
   movwf aux2	    ;aux2 <- w
   movlw .16	    ;w <- 16
   movwf aux3	    ;aux3 <- w
   
   movf aux1, w	    ;w <- aux1
   addwf aux2, f    ;aux2 <-aux1+aux2
   
   movlw b'11010'   ;w <- (11010)_2
   movwf aux5	    ;aux5 <- w
   negf aux5	    ;aux5 <- comp2(aux5)
   movf aux5, w	    ;w <- aux5
   addwf aux3,f	    ;aux3 <- w+aux3
  
   
   negf aux3	    ;aux3 <- com2(aux3)
   movf aux3,w	    ;w <- aux3
   addwf aux2,w	    ;w <- aux2 + w
   movwf aux4	    ;aux4 <- w
   
end