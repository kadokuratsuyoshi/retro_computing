#include <stdio.h>

int main()
{
	double t=0.0;
	double x=1.0;
	double v=0.0;
	double dt=0.01;
	double dx;
	double dv;
	double k=1.0;
	double m=1.0;
	double gamma=0.2;
	int n;

	for (n=0; n<5000; n++) {
		printf("%f %f %f\n", t, x, v);
		dx = dt * v;
		dv = dt * ((-k*x-gamma*v)/m);
		x = x + dx;
		v = v + dv;
		t = t + dt;
	}
	return 0;
}
