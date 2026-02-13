#include <stdio.h>

float calculate_battery(float current, float max) {
    if (max == 0) return 0;
    float percent = (current / max) * 100;
    printf("the percent is : \t%f\n", percent);
    return percent;
}