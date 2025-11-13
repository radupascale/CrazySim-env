# This script is used to calculate the values used to replace
# PWM2OMEGA inside CrtpUtils.h for the X500 drone model.

import numpy as np
from scipy.optimize import curve_fit

DSHOT_MIN_THROTTLE = 48
DSHOT_MAX_THROTTLE = 2047
DSHOT_RANGE = DSHOT_MAX_THROTTLE - DSHOT_MIN_THROTTLE

# Values taken from the X500 motor specs:
# https://cdn.shopify.com/s/files/1/0604/5905/7341/files/X500MotorSpec.png?v=1678791632
throttle_rpm = [
    (30, 4042),
    (35, 4469),
    (40, 4855),
    (45, 5301),
    (50, 5780),
    (55, 6298),
    (60, 6800),
    (65, 7281),
    (70, 7679),
    (75, 8096),
    (80, 8468),
    (85, 8867),
    (90, 9257),
    (95, 9675),
    (100, 9857)
]

dshot_values = 48 + (np.array([x for x, _ in throttle_rpm]) / 100.0) * (2047 - 48)
rad_s = np.array([y * (2 * np.pi / 60) for _, y in throttle_rpm])

def linear_model(x, a, b):
    return a * x + b

params_linear, _ = curve_fit(linear_model, dshot_values, rad_s)
print(f"Linear: OMEGA = {params_linear[0]:.6f} x DSHOT + {params_linear[1]:.6f}")