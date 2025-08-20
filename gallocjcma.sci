// Spring launch simulation

// Parameters
m = 0.5;           // mass in kg
k = 800;           // spring constant in N/m
x = 0.2;           // compression in meters

// Force and acceleration
F = k * x;
a = F / m;

// Velocity from energy
v = sqrt((k * x^2) / m);

// Display results
disp("Initial acceleration: " + string(a) + " m/s^2");
disp("Velocity at release: " + string(v) + " m/s");

// Time simulation (assuming constant acceleration over spring travel)
t = 0:0.001:0.02; // short time interval
s = 0.5 * a * t.^2;
v_t = a * t;

scf(0); plot(t, v_t); xlabel("Time (s)"); ylabel("Velocity (m/s)"); title("Velocity vs Time");
scf(1); plot(t, s); xlabel("Time (s)"); ylabel("Displacement (m)"); title("Displacement vs Time");
