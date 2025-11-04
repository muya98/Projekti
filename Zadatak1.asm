
_systemInit:

;Zadatak1.c,13 :: 		void systemInit()
;Zadatak1.c,15 :: 		mikrobus_gpioInit( _MIKROBUS2, _MIKROBUS_INT_PIN, _GPIO_INPUT );
	MOVLW       1
	MOVWF       FARG_mikrobus_gpioInit_bus+0 
	MOVLW       7
	MOVWF       FARG_mikrobus_gpioInit_pin+0 
	MOVLW       1
	MOVWF       FARG_mikrobus_gpioInit_direction+0 
	CALL        _mikrobus_gpioInit+0, 0
;Zadatak1.c,16 :: 		mikrobus_gpioInit( _MIKROBUS2, _MIKROBUS_RST_PIN, _GPIO_OUTPUT );
	MOVLW       1
	MOVWF       FARG_mikrobus_gpioInit_bus+0 
	MOVLW       1
	MOVWF       FARG_mikrobus_gpioInit_pin+0 
	CLRF        FARG_mikrobus_gpioInit_direction+0 
	CALL        _mikrobus_gpioInit+0, 0
;Zadatak1.c,17 :: 		mikrobus_gpioInit( _MIKROBUS2, _MIKROBUS_CS_PIN, _GPIO_OUTPUT );
	MOVLW       1
	MOVWF       FARG_mikrobus_gpioInit_bus+0 
	MOVLW       2
	MOVWF       FARG_mikrobus_gpioInit_pin+0 
	CLRF        FARG_mikrobus_gpioInit_direction+0 
	CALL        _mikrobus_gpioInit+0, 0
;Zadatak1.c,19 :: 		I2C1_Init( 100000 );
	MOVLW       40
	MOVWF       SSP1ADD+0 
	CALL        _I2C1_Init+0, 0
;Zadatak1.c,20 :: 		mikrobus_logInit( _LOG_USBUART, 9600 );
	MOVLW       16
	MOVWF       FARG_mikrobus_logInit_port+0 
	MOVLW       128
	MOVWF       FARG_mikrobus_logInit_baud+0 
	MOVLW       37
	MOVWF       FARG_mikrobus_logInit_baud+1 
	MOVLW       0
	MOVWF       FARG_mikrobus_logInit_baud+2 
	MOVWF       FARG_mikrobus_logInit_baud+3 
	CALL        _mikrobus_logInit+0, 0
;Zadatak1.c,21 :: 		mikrobus_logWrite("--- System Init ---", _LOG_LINE);
	MOVLW       ?lstr1_Zadatak1+0
	MOVWF       FARG_mikrobus_logWrite_data_+0 
	MOVLW       hi_addr(?lstr1_Zadatak1+0)
	MOVWF       FARG_mikrobus_logWrite_data_+1 
	MOVLW       2
	MOVWF       FARG_mikrobus_logWrite_format+0 
	CALL        _mikrobus_logWrite+0, 0
;Zadatak1.c,22 :: 		Delay_ms( 100 );
	MOVLW       3
	MOVWF       R11, 0
	MOVLW       8
	MOVWF       R12, 0
	MOVLW       119
	MOVWF       R13, 0
L_systemInit0:
	DECFSZ      R13, 1, 1
	BRA         L_systemInit0
	DECFSZ      R12, 1, 1
	BRA         L_systemInit0
	DECFSZ      R11, 1, 1
	BRA         L_systemInit0
;Zadatak1.c,23 :: 		}
L_end_systemInit:
	RETURN      0
; end of _systemInit

_read:

;Zadatak1.c,25 :: 		uint8_t read(char read){
;Zadatak1.c,27 :: 		I2C1_Start();
	CALL        _I2C1_Start+0, 0
;Zadatak1.c,28 :: 		I2C1_Wr(0x0F<<1);
	MOVLW       30
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;Zadatak1.c,29 :: 		I2C1_Wr(read);
	MOVF        FARG_read_read+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;Zadatak1.c,30 :: 		I2C1_Repeated_Start();
	CALL        _I2C1_Repeated_Start+0, 0
;Zadatak1.c,31 :: 		I2C1_Wr((0x0F<<1)|1);
	MOVLW       31
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;Zadatak1.c,32 :: 		reg = I2C1_Rd(0);
	CLRF        FARG_I2C1_Rd_ack+0 
	CALL        _I2C1_Rd+0, 0
	MOVF        R0, 0 
	MOVWF       read_reg_L0+0 
	MOVLW       0
	MOVWF       read_reg_L0+1 
;Zadatak1.c,33 :: 		I2C1_Stop();
	CALL        _I2C1_Stop+0, 0
;Zadatak1.c,34 :: 		return reg;
	MOVF        read_reg_L0+0, 0 
	MOVWF       R0 
;Zadatak1.c,35 :: 		}
L_end_read:
	RETURN      0
; end of _read

_write:

;Zadatak1.c,37 :: 		void write(char reg, char value){
;Zadatak1.c,39 :: 		I2C1_Start();
	CALL        _I2C1_Start+0, 0
;Zadatak1.c,40 :: 		I2C1_Wr(0x0F<<1);
	MOVLW       30
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;Zadatak1.c,41 :: 		I2C1_Wr(reg);
	MOVF        FARG_write_reg+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;Zadatak1.c,42 :: 		I2C1_Wr(value);
	MOVF        FARG_write_value+0, 0 
	MOVWF       FARG_I2C1_Wr_data_+0 
	CALL        _I2C1_Wr+0, 0
;Zadatak1.c,44 :: 		}
L_end_write:
	RETURN      0
; end of _write

_read_data:

;Zadatak1.c,46 :: 		void read_data(float *x_mag, float *y_mag, float *z_mag)
;Zadatak1.c,49 :: 		x = read(0x03);
	MOVLW       3
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
	MOVF        R0, 0 
	MOVWF       read_data_x_L0+0 
	MOVLW       0
	MOVWF       read_data_x_L0+1 
;Zadatak1.c,50 :: 		x |= (int16_t)(read(0x04)<<8);
	MOVLW       4
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
	MOVF        R0, 0 
	MOVWF       R2 
	CLRF        R1 
	MOVF        R1, 0 
	IORWF       read_data_x_L0+0, 1 
	MOVF        R2, 0 
	IORWF       read_data_x_L0+1, 1 
;Zadatak1.c,51 :: 		y = read(0x05);
	MOVLW       5
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
	MOVF        R0, 0 
	MOVWF       read_data_y_L0+0 
	MOVLW       0
	MOVWF       read_data_y_L0+1 
;Zadatak1.c,52 :: 		y |= (int16_t)(read(0x06)<<8);
	MOVLW       6
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
	MOVF        R0, 0 
	MOVWF       R2 
	CLRF        R1 
	MOVF        R1, 0 
	IORWF       read_data_y_L0+0, 1 
	MOVF        R2, 0 
	IORWF       read_data_y_L0+1, 1 
;Zadatak1.c,53 :: 		z = read(0x07);
	MOVLW       7
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
	MOVF        R0, 0 
	MOVWF       read_data_z_L0+0 
	MOVLW       0
	MOVWF       read_data_z_L0+1 
;Zadatak1.c,54 :: 		z |= (int16_t)(read(0x08)<<8);
	MOVLW       8
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
	MOVF        R0, 0 
	MOVWF       R2 
	CLRF        R1 
	MOVF        R1, 0 
	IORWF       read_data_z_L0+0, 1 
	MOVF        R2, 0 
	IORWF       read_data_z_L0+1, 1 
;Zadatak1.c,55 :: 		read(0x09);
	MOVLW       9
	MOVWF       FARG_read_read+0 
	CALL        _read+0, 0
;Zadatak1.c,57 :: 		*x_mag = (float)x*0.181640625;
	MOVF        read_data_x_L0+0, 0 
	MOVWF       R0 
	MOVF        read_data_x_L0+1, 0 
	MOVWF       R1 
	CALL        _int2double+0, 0
	MOVLW       0
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVLW       58
	MOVWF       R6 
	MOVLW       124
	MOVWF       R7 
	CALL        _Mul_32x32_FP+0, 0
	MOVFF       FARG_read_data_x_mag+0, FSR1
	MOVFF       FARG_read_data_x_mag+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
	MOVF        R1, 0 
	MOVWF       POSTINC1+0 
	MOVF        R2, 0 
	MOVWF       POSTINC1+0 
	MOVF        R3, 0 
	MOVWF       POSTINC1+0 
;Zadatak1.c,58 :: 		*y_mag = (float)y*0.1822265625;
	MOVF        read_data_y_L0+0, 0 
	MOVWF       R0 
	MOVF        read_data_y_L0+1, 0 
	MOVWF       R1 
	CALL        _int2double+0, 0
	MOVLW       154
	MOVWF       R4 
	MOVLW       153
	MOVWF       R5 
	MOVLW       58
	MOVWF       R6 
	MOVLW       124
	MOVWF       R7 
	CALL        _Mul_32x32_FP+0, 0
	MOVFF       FARG_read_data_y_mag+0, FSR1
	MOVFF       FARG_read_data_y_mag+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
	MOVF        R1, 0 
	MOVWF       POSTINC1+0 
	MOVF        R2, 0 
	MOVWF       POSTINC1+0 
	MOVF        R3, 0 
	MOVWF       POSTINC1+0 
;Zadatak1.c,59 :: 		*z_mag = (float)z*0.1740234375;
	MOVF        read_data_z_L0+0, 0 
	MOVWF       R0 
	MOVF        read_data_z_L0+1, 0 
	MOVWF       R1 
	CALL        _int2double+0, 0
	MOVLW       51
	MOVWF       R4 
	MOVLW       51
	MOVWF       R5 
	MOVLW       50
	MOVWF       R6 
	MOVLW       124
	MOVWF       R7 
	CALL        _Mul_32x32_FP+0, 0
	MOVFF       FARG_read_data_z_mag+0, FSR1
	MOVFF       FARG_read_data_z_mag+1, FSR1H
	MOVF        R0, 0 
	MOVWF       POSTINC1+0 
	MOVF        R1, 0 
	MOVWF       POSTINC1+0 
	MOVF        R2, 0 
	MOVWF       POSTINC1+0 
	MOVF        R3, 0 
	MOVWF       POSTINC1+0 
;Zadatak1.c,60 :: 		}
L_end_read_data:
	RETURN      0
; end of _read_data

Zadatak1_initMain:

;Zadatak1.c,61 :: 		static void initMain(){
;Zadatak1.c,62 :: 		Glcd_Init();                           //Inicijalizacija displeja
	CALL        _Glcd_Init+0, 0
;Zadatak1.c,63 :: 		Glcd_Fill(0x00);                       //Brisanje GLCD-a
	CLRF        FARG_Glcd_Fill_pattern+0 
	CALL        _Glcd_Fill+0, 0
;Zadatak1.c,64 :: 		Glcd_Circle(x1,y1,25,1);
	MOVF        _x1+0, 0 
	MOVWF       R0 
	MOVF        _x1+1, 0 
	MOVWF       R1 
	MOVF        _x1+2, 0 
	MOVWF       R2 
	MOVF        _x1+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Circle_x_center+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Circle_x_center+1 
	MOVF        _y1+0, 0 
	MOVWF       R0 
	MOVF        _y1+1, 0 
	MOVWF       R1 
	MOVF        _y1+2, 0 
	MOVWF       R2 
	MOVF        _y1+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Circle_y_center+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Circle_y_center+1 
	MOVLW       25
	MOVWF       FARG_Glcd_Circle_radius+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Circle_radius+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Circle_color+0 
	CALL        _Glcd_Circle+0, 0
;Zadatak1.c,67 :: 		}
L_end_initMain:
	RETURN      0
; end of Zadatak1_initMain

_main:

;Zadatak1.c,72 :: 		void main()
;Zadatak1.c,74 :: 		initMain();
	CALL        Zadatak1_initMain+0, 0
;Zadatak1.c,76 :: 		systemInit();
	CALL        _systemInit+0, 0
;Zadatak1.c,78 :: 		write(0xB,0x01);
	MOVLW       11
	MOVWF       FARG_write_reg+0 
	MOVLW       1
	MOVWF       FARG_write_value+0 
	CALL        _write+0, 0
;Zadatak1.c,79 :: 		write(0xA,0x16);
	MOVLW       10
	MOVWF       FARG_write_reg+0 
	MOVLW       22
	MOVWF       FARG_write_value+0 
	CALL        _write+0, 0
;Zadatak1.c,81 :: 		while (1)
L_main1:
;Zadatak1.c,83 :: 		Glcd_Circle(x1,y1,25,1);
	MOVF        _x1+0, 0 
	MOVWF       R0 
	MOVF        _x1+1, 0 
	MOVWF       R1 
	MOVF        _x1+2, 0 
	MOVWF       R2 
	MOVF        _x1+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Circle_x_center+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Circle_x_center+1 
	MOVF        _y1+0, 0 
	MOVWF       R0 
	MOVF        _y1+1, 0 
	MOVWF       R1 
	MOVF        _y1+2, 0 
	MOVWF       R2 
	MOVF        _y1+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Circle_y_center+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Circle_y_center+1 
	MOVLW       25
	MOVWF       FARG_Glcd_Circle_radius+0 
	MOVLW       0
	MOVWF       FARG_Glcd_Circle_radius+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Circle_color+0 
	CALL        _Glcd_Circle+0, 0
;Zadatak1.c,84 :: 		Glcd_Line(x1,y1,x2,y2,1);
	MOVF        _x1+0, 0 
	MOVWF       R0 
	MOVF        _x1+1, 0 
	MOVWF       R1 
	MOVF        _x1+2, 0 
	MOVWF       R2 
	MOVF        _x1+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_x_start+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_x_start+1 
	MOVF        _y1+0, 0 
	MOVWF       R0 
	MOVF        _y1+1, 0 
	MOVWF       R1 
	MOVF        _y1+2, 0 
	MOVWF       R2 
	MOVF        _y1+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_y_start+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_y_start+1 
	MOVF        _x2+0, 0 
	MOVWF       R0 
	MOVF        _x2+1, 0 
	MOVWF       R1 
	MOVF        _x2+2, 0 
	MOVWF       R2 
	MOVF        _x2+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_x_end+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_x_end+1 
	MOVF        _y2+0, 0 
	MOVWF       R0 
	MOVF        _y2+1, 0 
	MOVWF       R1 
	MOVF        _y2+2, 0 
	MOVWF       R2 
	MOVF        _y2+3, 0 
	MOVWF       R3 
	CALL        _double2int+0, 0
	MOVF        R0, 0 
	MOVWF       FARG_Glcd_Line_y_end+0 
	MOVF        R1, 0 
	MOVWF       FARG_Glcd_Line_y_end+1 
	MOVLW       1
	MOVWF       FARG_Glcd_Line_color+0 
	CALL        _Glcd_Line+0, 0
;Zadatak1.c,85 :: 		delay_ms(1000);
	MOVLW       21
	MOVWF       R11, 0
	MOVLW       75
	MOVWF       R12, 0
	MOVLW       190
	MOVWF       R13, 0
L_main3:
	DECFSZ      R13, 1, 1
	BRA         L_main3
	DECFSZ      R12, 1, 1
	BRA         L_main3
	DECFSZ      R11, 1, 1
	BRA         L_main3
	NOP
;Zadatak1.c,86 :: 		Glcd_Fill(0x00);
	CLRF        FARG_Glcd_Fill_pattern+0 
	CALL        _Glcd_Fill+0, 0
;Zadatak1.c,87 :: 		read_data(&x_mag, &y_mag, &z_mag);
	MOVLW       _x_mag+0
	MOVWF       FARG_read_data_x_mag+0 
	MOVLW       hi_addr(_x_mag+0)
	MOVWF       FARG_read_data_x_mag+1 
	MOVLW       _y_mag+0
	MOVWF       FARG_read_data_y_mag+0 
	MOVLW       hi_addr(_y_mag+0)
	MOVWF       FARG_read_data_y_mag+1 
	MOVLW       _z_mag+0
	MOVWF       FARG_read_data_z_mag+0 
	MOVLW       hi_addr(_z_mag+0)
	MOVWF       FARG_read_data_z_mag+1 
	CALL        _read_data+0, 0
;Zadatak1.c,88 :: 		if(x_mag<maks){
	MOVF        _maks+0, 0 
	MOVWF       R4 
	MOVF        _maks+1, 0 
	MOVWF       R5 
	MOVF        _maks+2, 0 
	MOVWF       R6 
	MOVF        _maks+3, 0 
	MOVWF       R7 
	MOVF        _x_mag+0, 0 
	MOVWF       R0 
	MOVF        _x_mag+1, 0 
	MOVWF       R1 
	MOVF        _x_mag+2, 0 
	MOVWF       R2 
	MOVF        _x_mag+3, 0 
	MOVWF       R3 
	CALL        _Compare_Double+0, 0
	MOVLW       1
	BTFSC       STATUS+0, 0 
	MOVLW       0
	MOVWF       R0 
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main4
;Zadatak1.c,89 :: 		maks=x_mag;
	MOVF        _x_mag+0, 0 
	MOVWF       _maks+0 
	MOVF        _x_mag+1, 0 
	MOVWF       _maks+1 
	MOVF        _x_mag+2, 0 
	MOVWF       _maks+2 
	MOVF        _x_mag+3, 0 
	MOVWF       _maks+3 
;Zadatak1.c,90 :: 		}
L_main4:
;Zadatak1.c,91 :: 		if(x_mag>mini){
	MOVF        _x_mag+0, 0 
	MOVWF       R4 
	MOVF        _x_mag+1, 0 
	MOVWF       R5 
	MOVF        _x_mag+2, 0 
	MOVWF       R6 
	MOVF        _x_mag+3, 0 
	MOVWF       R7 
	MOVF        _mini+0, 0 
	MOVWF       R0 
	MOVF        _mini+1, 0 
	MOVWF       R1 
	MOVF        _mini+2, 0 
	MOVWF       R2 
	MOVF        _mini+3, 0 
	MOVWF       R3 
	CALL        _Compare_Double+0, 0
	MOVLW       1
	BTFSC       STATUS+0, 0 
	MOVLW       0
	MOVWF       R0 
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main5
;Zadatak1.c,92 :: 		mini=x_mag;
	MOVF        _x_mag+0, 0 
	MOVWF       _mini+0 
	MOVF        _x_mag+1, 0 
	MOVWF       _mini+1 
	MOVF        _x_mag+2, 0 
	MOVWF       _mini+2 
	MOVF        _x_mag+3, 0 
	MOVWF       _mini+3 
;Zadatak1.c,93 :: 		}
L_main5:
;Zadatak1.c,96 :: 		angle=(180/(maks-mini))*(x_mag-mini);
	MOVF        _mini+0, 0 
	MOVWF       R4 
	MOVF        _mini+1, 0 
	MOVWF       R5 
	MOVF        _mini+2, 0 
	MOVWF       R6 
	MOVF        _mini+3, 0 
	MOVWF       R7 
	MOVF        _maks+0, 0 
	MOVWF       R0 
	MOVF        _maks+1, 0 
	MOVWF       R1 
	MOVF        _maks+2, 0 
	MOVWF       R2 
	MOVF        _maks+3, 0 
	MOVWF       R3 
	CALL        _Sub_32x32_FP+0, 0
	MOVF        R0, 0 
	MOVWF       R4 
	MOVF        R1, 0 
	MOVWF       R5 
	MOVF        R2, 0 
	MOVWF       R6 
	MOVF        R3, 0 
	MOVWF       R7 
	MOVLW       0
	MOVWF       R0 
	MOVLW       0
	MOVWF       R1 
	MOVLW       52
	MOVWF       R2 
	MOVLW       134
	MOVWF       R3 
	CALL        _Div_32x32_FP+0, 0
	MOVF        R0, 0 
	MOVWF       FLOC__main+0 
	MOVF        R1, 0 
	MOVWF       FLOC__main+1 
	MOVF        R2, 0 
	MOVWF       FLOC__main+2 
	MOVF        R3, 0 
	MOVWF       FLOC__main+3 
	MOVF        _mini+0, 0 
	MOVWF       R4 
	MOVF        _mini+1, 0 
	MOVWF       R5 
	MOVF        _mini+2, 0 
	MOVWF       R6 
	MOVF        _mini+3, 0 
	MOVWF       R7 
	MOVF        _x_mag+0, 0 
	MOVWF       R0 
	MOVF        _x_mag+1, 0 
	MOVWF       R1 
	MOVF        _x_mag+2, 0 
	MOVWF       R2 
	MOVF        _x_mag+3, 0 
	MOVWF       R3 
	CALL        _Sub_32x32_FP+0, 0
	MOVF        FLOC__main+0, 0 
	MOVWF       R4 
	MOVF        FLOC__main+1, 0 
	MOVWF       R5 
	MOVF        FLOC__main+2, 0 
	MOVWF       R6 
	MOVF        FLOC__main+3, 0 
	MOVWF       R7 
	CALL        _Mul_32x32_FP+0, 0
	MOVF        R0, 0 
	MOVWF       _angle+0 
	MOVF        R1, 0 
	MOVWF       _angle+1 
	MOVF        R2, 0 
	MOVWF       _angle+2 
	MOVF        R3, 0 
	MOVWF       _angle+3 
;Zadatak1.c,97 :: 		if(y_mag<-13){
	MOVLW       0
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVLW       208
	MOVWF       R6 
	MOVLW       130
	MOVWF       R7 
	MOVF        _y_mag+0, 0 
	MOVWF       R0 
	MOVF        _y_mag+1, 0 
	MOVWF       R1 
	MOVF        _y_mag+2, 0 
	MOVWF       R2 
	MOVF        _y_mag+3, 0 
	MOVWF       R3 
	CALL        _Compare_Double+0, 0
	MOVLW       1
	BTFSC       STATUS+0, 0 
	MOVLW       0
	MOVWF       R0 
	MOVF        R0, 1 
	BTFSC       STATUS+0, 2 
	GOTO        L_main6
;Zadatak1.c,98 :: 		angle+=180;
	MOVF        _angle+0, 0 
	MOVWF       R0 
	MOVF        _angle+1, 0 
	MOVWF       R1 
	MOVF        _angle+2, 0 
	MOVWF       R2 
	MOVF        _angle+3, 0 
	MOVWF       R3 
	MOVLW       0
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVLW       52
	MOVWF       R6 
	MOVLW       134
	MOVWF       R7 
	CALL        _Add_32x32_FP+0, 0
	MOVF        R0, 0 
	MOVWF       _angle+0 
	MOVF        R1, 0 
	MOVWF       _angle+1 
	MOVF        R2, 0 
	MOVWF       _angle+2 
	MOVF        R3, 0 
	MOVWF       _angle+3 
;Zadatak1.c,99 :: 		}
L_main6:
;Zadatak1.c,100 :: 		x2=cos(angle)*25+x1;
	MOVF        _angle+0, 0 
	MOVWF       FARG_cos_f+0 
	MOVF        _angle+1, 0 
	MOVWF       FARG_cos_f+1 
	MOVF        _angle+2, 0 
	MOVWF       FARG_cos_f+2 
	MOVF        _angle+3, 0 
	MOVWF       FARG_cos_f+3 
	CALL        _cos+0, 0
	MOVLW       0
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVLW       72
	MOVWF       R6 
	MOVLW       131
	MOVWF       R7 
	CALL        _Mul_32x32_FP+0, 0
	MOVF        _x1+0, 0 
	MOVWF       R4 
	MOVF        _x1+1, 0 
	MOVWF       R5 
	MOVF        _x1+2, 0 
	MOVWF       R6 
	MOVF        _x1+3, 0 
	MOVWF       R7 
	CALL        _Add_32x32_FP+0, 0
	MOVF        R0, 0 
	MOVWF       _x2+0 
	MOVF        R1, 0 
	MOVWF       _x2+1 
	MOVF        R2, 0 
	MOVWF       _x2+2 
	MOVF        R3, 0 
	MOVWF       _x2+3 
;Zadatak1.c,101 :: 		y2=sin(angle)*25+y1;
	MOVF        _angle+0, 0 
	MOVWF       FARG_sin_f+0 
	MOVF        _angle+1, 0 
	MOVWF       FARG_sin_f+1 
	MOVF        _angle+2, 0 
	MOVWF       FARG_sin_f+2 
	MOVF        _angle+3, 0 
	MOVWF       FARG_sin_f+3 
	CALL        _sin+0, 0
	MOVLW       0
	MOVWF       R4 
	MOVLW       0
	MOVWF       R5 
	MOVLW       72
	MOVWF       R6 
	MOVLW       131
	MOVWF       R7 
	CALL        _Mul_32x32_FP+0, 0
	MOVF        _y1+0, 0 
	MOVWF       R4 
	MOVF        _y1+1, 0 
	MOVWF       R5 
	MOVF        _y1+2, 0 
	MOVWF       R6 
	MOVF        _y1+3, 0 
	MOVWF       R7 
	CALL        _Add_32x32_FP+0, 0
	MOVF        R0, 0 
	MOVWF       _y2+0 
	MOVF        R1, 0 
	MOVWF       _y2+1 
	MOVF        R2, 0 
	MOVWF       _y2+2 
	MOVF        R3, 0 
	MOVWF       _y2+3 
;Zadatak1.c,102 :: 		sprintf(demoText,"X: %.2f uT, Y: %.2f uT, Z: %.2f uT",x_mag, y_mag, z_mag);
	MOVLW       _demoText+0
	MOVWF       FARG_sprintf_wh+0 
	MOVLW       hi_addr(_demoText+0)
	MOVWF       FARG_sprintf_wh+1 
	MOVLW       ?lstr_2_Zadatak1+0
	MOVWF       FARG_sprintf_f+0 
	MOVLW       hi_addr(?lstr_2_Zadatak1+0)
	MOVWF       FARG_sprintf_f+1 
	MOVLW       higher_addr(?lstr_2_Zadatak1+0)
	MOVWF       FARG_sprintf_f+2 
	MOVF        _x_mag+0, 0 
	MOVWF       FARG_sprintf_wh+5 
	MOVF        _x_mag+1, 0 
	MOVWF       FARG_sprintf_wh+6 
	MOVF        _x_mag+2, 0 
	MOVWF       FARG_sprintf_wh+7 
	MOVF        _x_mag+3, 0 
	MOVWF       FARG_sprintf_wh+8 
	MOVF        _y_mag+0, 0 
	MOVWF       FARG_sprintf_wh+9 
	MOVF        _y_mag+1, 0 
	MOVWF       FARG_sprintf_wh+10 
	MOVF        _y_mag+2, 0 
	MOVWF       FARG_sprintf_wh+11 
	MOVF        _y_mag+3, 0 
	MOVWF       FARG_sprintf_wh+12 
	MOVF        _z_mag+0, 0 
	MOVWF       FARG_sprintf_wh+13 
	MOVF        _z_mag+1, 0 
	MOVWF       FARG_sprintf_wh+14 
	MOVF        _z_mag+2, 0 
	MOVWF       FARG_sprintf_wh+15 
	MOVF        _z_mag+3, 0 
	MOVWF       FARG_sprintf_wh+16 
	CALL        _sprintf+0, 0
;Zadatak1.c,103 :: 		mikrobus_logWrite(demoText, _LOG_LINE);
	MOVLW       _demoText+0
	MOVWF       FARG_mikrobus_logWrite_data_+0 
	MOVLW       hi_addr(_demoText+0)
	MOVWF       FARG_mikrobus_logWrite_data_+1 
	MOVLW       2
	MOVWF       FARG_mikrobus_logWrite_format+0 
	CALL        _mikrobus_logWrite+0, 0
;Zadatak1.c,104 :: 		sprintf(demoText,"X2: %.2f uT, Y2: %.2f uT, Z: %.2f uT\n",angle, y2);
	MOVLW       _demoText+0
	MOVWF       FARG_sprintf_wh+0 
	MOVLW       hi_addr(_demoText+0)
	MOVWF       FARG_sprintf_wh+1 
	MOVLW       ?lstr_3_Zadatak1+0
	MOVWF       FARG_sprintf_f+0 
	MOVLW       hi_addr(?lstr_3_Zadatak1+0)
	MOVWF       FARG_sprintf_f+1 
	MOVLW       higher_addr(?lstr_3_Zadatak1+0)
	MOVWF       FARG_sprintf_f+2 
	MOVF        _angle+0, 0 
	MOVWF       FARG_sprintf_wh+5 
	MOVF        _angle+1, 0 
	MOVWF       FARG_sprintf_wh+6 
	MOVF        _angle+2, 0 
	MOVWF       FARG_sprintf_wh+7 
	MOVF        _angle+3, 0 
	MOVWF       FARG_sprintf_wh+8 
	MOVF        _y2+0, 0 
	MOVWF       FARG_sprintf_wh+9 
	MOVF        _y2+1, 0 
	MOVWF       FARG_sprintf_wh+10 
	MOVF        _y2+2, 0 
	MOVWF       FARG_sprintf_wh+11 
	MOVF        _y2+3, 0 
	MOVWF       FARG_sprintf_wh+12 
	CALL        _sprintf+0, 0
;Zadatak1.c,105 :: 		mikrobus_logWrite(demoText, _LOG_LINE);
	MOVLW       _demoText+0
	MOVWF       FARG_mikrobus_logWrite_data_+0 
	MOVLW       hi_addr(_demoText+0)
	MOVWF       FARG_mikrobus_logWrite_data_+1 
	MOVLW       2
	MOVWF       FARG_mikrobus_logWrite_format+0 
	CALL        _mikrobus_logWrite+0, 0
;Zadatak1.c,125 :: 		}
	GOTO        L_main1
;Zadatak1.c,126 :: 		}
L_end_main:
	GOTO        $+0
; end of _main
