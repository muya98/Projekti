#line 1 "C:/Users/Marko/AppData/Desktop/MMAS1/v6/2. ADC-GLCD-grafik/Zadatak1.c"
#line 1 "c:/users/marko/appdata/desktop/mmas1/v6/2. adc-glcd-grafik/zadatak1.h"




char GLCD_DataPort at PORTD;

sbit GLCD_CS1 at RB0_bit;
sbit GLCD_CS2 at RB1_bit;
sbit GLCD_RS at RB2_bit;
sbit GLCD_RW at RB3_bit;
sbit GLCD_EN at RB4_bit;
sbit GLCD_RST at RB5_bit;

sbit GLCD_CS1_Direction at TRISB0_bit;
sbit GLCD_CS2_Direction at TRISB1_bit;
sbit GLCD_RS_Direction at TRISB2_bit;
sbit GLCD_RW_Direction at TRISB3_bit;
sbit GLCD_EN_Direction at TRISB4_bit;
sbit GLCD_RST_Direction at TRISB5_bit;
#line 1 "c:/users/marko/appdata/desktop/mmas1/v6/2. adc-glcd-grafik/click_compass2_types.h"
#line 1 "c:/users/public/documents/mikroelektronika/mikroc pro for pic/include/stdint.h"




typedef signed char int8_t;
typedef signed int int16_t;
typedef signed long int int32_t;


typedef unsigned char uint8_t;
typedef unsigned int uint16_t;
typedef unsigned long int uint32_t;


typedef signed char int_least8_t;
typedef signed int int_least16_t;
typedef signed long int int_least32_t;


typedef unsigned char uint_least8_t;
typedef unsigned int uint_least16_t;
typedef unsigned long int uint_least32_t;



typedef signed char int_fast8_t;
typedef signed int int_fast16_t;
typedef signed long int int_fast32_t;


typedef unsigned char uint_fast8_t;
typedef unsigned int uint_fast16_t;
typedef unsigned long int uint_fast32_t;


typedef signed int intptr_t;
typedef unsigned int uintptr_t;


typedef signed long int intmax_t;
typedef unsigned long int uintmax_t;
#line 1 "c:/users/marko/appdata/desktop/mmas1/v6/2. adc-glcd-grafik/click_compass2_config.h"
#line 1 "c:/users/marko/appdata/desktop/mmas1/v6/2. adc-glcd-grafik/click_compass2_types.h"
#line 3 "c:/users/marko/appdata/desktop/mmas1/v6/2. adc-glcd-grafik/click_compass2_config.h"
const uint32_t _COMPASS2_SPI_CFG[ 4 ] =
{
 _SPI_MASTER_OSC_DIV64,
 _SPI_DATA_SAMPLE_MIDDLE,
 _SPI_CLK_IDLE_LOW,
 _SPI_LOW_2_HIGH
};

const uint32_t _COMPASS2_I2C_CFG[ 1 ] =
{
 100000
};
#line 1 "c:/users/public/documents/mikroelektronika/mikroc pro for pic/include/stdint.h"
#line 9 "C:/Users/Marko/AppData/Desktop/MMAS1/v6/2. ADC-GLCD-grafik/Zadatak1.c"
 float x1=33,y1=33,x2 = 10,y2 = 10;
 float x_mag, y_mag, z_mag;
 float angle,maks=-60,mini=-60;
 char temp[8];
void systemInit()
{
 mikrobus_gpioInit( _MIKROBUS2, _MIKROBUS_INT_PIN, _GPIO_INPUT );
 mikrobus_gpioInit( _MIKROBUS2, _MIKROBUS_RST_PIN, _GPIO_OUTPUT );
 mikrobus_gpioInit( _MIKROBUS2, _MIKROBUS_CS_PIN, _GPIO_OUTPUT );

 I2C1_Init( 100000 );
 mikrobus_logInit( _LOG_USBUART, 9600 );
 mikrobus_logWrite("--- System Init ---", _LOG_LINE);
 Delay_ms( 100 );
}

uint8_t read(char read){
 int reg;
 I2C1_Start();
 I2C1_Wr(0x0F<<1);
 I2C1_Wr(read);
 I2C1_Repeated_Start();
 I2C1_Wr((0x0F<<1)|1);
 reg = I2C1_Rd(0);
 I2C1_Stop();
 return reg;
}

void write(char reg, char value){

 I2C1_Start();
 I2C1_Wr(0x0F<<1);
 I2C1_Wr(reg);
 I2C1_Wr(value);

}

void read_data(float *x_mag, float *y_mag, float *z_mag)
{
 int16_t x,y,z;
 x = read(0x03);
 x |= (int16_t)(read(0x04)<<8);
 y = read(0x05);
 y |= (int16_t)(read(0x06)<<8);
 z = read(0x07);
 z |= (int16_t)(read(0x08)<<8);
 read(0x09);

 *x_mag = (float)x*0.181640625;
 *y_mag = (float)y*0.1822265625;
 *z_mag = (float)z*0.1740234375;
}
static void initMain(){
 Glcd_Init();
 Glcd_Fill(0x00);
 Glcd_Circle(x1,y1,25,1);


}


char demoText[ 50 ];

void main()
{
 initMain();

 systemInit();

 write(0xB,0x01);
 write(0xA,0x16);

 while (1)
 {
 Glcd_Circle(x1,y1,25,1);
 Glcd_Line(x1,y1,x2,y2,1);
 delay_ms(1000);
 Glcd_Fill(0x00);
 read_data(&x_mag, &y_mag, &z_mag);
 if(x_mag<maks){
 maks=x_mag;
 }
 if(x_mag>mini){
 mini=x_mag;
 }


 angle=(180/(maks-mini))*(x_mag-mini);
 if(y_mag<-13){
 angle+=180;
 }
 x2=cos(angle)*25+x1;
 y2=sin(angle)*25+y1;
 sprintf(demoText,"X: %.2f uT, Y: %.2f uT, Z: %.2f uT",x_mag, y_mag, z_mag);
 mikrobus_logWrite(demoText, _LOG_LINE);
 sprintf(demoText,"X2: %.2f uT, Y2: %.2f uT, Z: %.2f uT\n",angle, y2);
 mikrobus_logWrite(demoText, _LOG_LINE);
#line 125 "C:/Users/Marko/AppData/Desktop/MMAS1/v6/2. ADC-GLCD-grafik/Zadatak1.c"
 }
}
