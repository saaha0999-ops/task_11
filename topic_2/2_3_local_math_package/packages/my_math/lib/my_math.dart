int add(int a, int b) => a + b;
int gcd(int a, int b) => b == 0 ? a.abs() : gcd(b, a % b);
int factorial(int n) => n <= 1 ? 1 : n * factorial(n - 1);
