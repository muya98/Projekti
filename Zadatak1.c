#include "Click_Compass2_types.h"
#include "Click_Compass2_config.h"
#include "stdint.h"
#include "math.h"

#define PI 3.141592

// GLCD centar i poluprečnik kruga
float x1 = 33, y1 = 33, radius = 25;
float x2, y2;

float x_mag, y_mag, z_mag;
float angle;
char demoText[50];

// ----- Sistem inicijalizacija -----
void systemInit()
{
    mikrobus_gpioInit(_MIKROBUS2, _MIKROBUS_INT_PIN, _GPIO_INPUT);
    mikrobus_gpioInit(_MIKROBUS2, _MIKROBUS_RST_PIN, _GPIO_OUTPUT);
    mikrobus_gpioInit(_MIKROBUS2, _MIKROBUS_CS_PIN, _GPIO_OUTPUT);

    I2C1_Init(100000);                   // I2C 100 kHz
    mikrobus_logInit(_LOG_USBUART, 9600);
    mikrobus_logWrite("--- System Init ---", _LOG_LINE);
    Delay_ms(100);
}

// ----- I2C write -----
void writeRegister(char reg, char value)
{
    I2C1_Start();
    I2C1_Wr(0x0F << 1); // Compass 2 I2C adresa za pisanje
    I2C1_Wr(reg);
    I2C1_Wr(value);
    I2C1_Stop();
}

// ----- I2C read jednog registra -----
uint8_t readRegister(char reg)
{
    uint8_t val;
    I2C1_Start();
    I2C1_Wr(0x0F << 1);
    I2C1_Wr(reg);
    I2C1_Repeated_Start();
    I2C1_Wr((0x0F << 1) | 1);
    val = I2C1_Rd(0);
    I2C1_Stop();
    return val;
}

// ----- Čitanje X/Y/Z iz kompas senzora -----
void readCompassData(float *x, float *y, float *z)
{
    int16_t x_raw, y_raw, z_raw;

    x_raw = (int16_t)((readRegister(0x04) << 8) | readRegister(0x03));
    y_raw = (int16_t)((readRegister(0x06) << 8) | readRegister(0x05));
    z_raw = (int16_t)((readRegister(0x08) << 8) | readRegister(0x07));

    *x = (float)x_raw * 0.181640625;
    *y = (float)y_raw * 0.1822265625;
    *z = (float)z_raw * 0.1740234375;
}

// ----- GLCD inicijalizacija -----
void initGLCD()
{
    Glcd_Init();
    Glcd_Fill(0x00);
    Glcd_Circle(x1, y1, radius, 1);
}

// ----- Crtanje strelice kompas -----
void drawCompassArrow(float angle)
{
    x2 = cos(angle * PI / 180.0) * radius + x1;
    y2 = sin(angle * PI / 180.0) * radius + y1;

    Glcd_Fill(0x00);                // briše prethodnu strelicu
    Glcd_Circle(x1, y1, radius, 1);
    Glcd_Line(x1, y1, x2, y2, 1);
}

// ----- Glavni program -----
void main()
{
    initGLCD();
    systemInit();

    // Init Compass 2 Click
    writeRegister(0x0B, 0x01);   // Set/Reset pulse
    writeRegister(0x0A, 0x16);   // Continuous measurement mode

    while(1)
    {
        readCompassData(&x_mag, &y_mag, &z_mag);

        // računanje ugla u stepenima
        angle = atan2(y_mag, x_mag) * 180.0 / PI;
        if(angle < 0) angle += 360.0;

        drawCompassArrow(angle);

        // UART log
        sprintf(demoText,"X: %.2f uT, Y: %.2f uT, Z: %.2f uT", x_mag, y_mag, z_mag);
        mikrobus_logWrite(demoText, _LOG_LINE);

        sprintf(demoText,"Angle: %.2f deg, X2: %.2f, Y2: %.2f", angle, x2, y2);
        mikrobus_logWrite(demoText, _LOG_LINE);

        Delay_ms(500);
    }
}
