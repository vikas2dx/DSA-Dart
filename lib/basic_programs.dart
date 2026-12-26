class BasicPrograms() {
  bool isPrimeNumber(int num) {
    if (num <= 1) return false;

    for (int i = 2; i <= num ~/ 2; i++) {
      if (num % i == 0) return false;
    }
    return true;
  }

  bool isPalindrome(int num) {
    if (num < 0) return false;
    var temp = num;
    var reverse = 0;

    while (temp != 0) {
      var digits = temp % 10;
      reverse = reverse * 10 + digits;
      temp = temp ~/ 10;
    }

    return reverse == num;
  }

  void printFibonacci(int num) {
    int a = 0;
    int b = 1;
    for (int i = 0; i < 10; i++) {
      print(a);
      int c = a + b;
      a = b;
      b = c;
    }
  }

  bool isArmstrongNumber(int num) {
    if (num < 0) return false;
    int digits = num.toString().length;
    var sum = 0;
    var temp = num;

    while (temp != 0) {
      int digit = temp % 10;

      int power = 1;
      for (int i = 0; i < digits; i++) {
        power = power * digit;
      }
      sum = sum + power;
      temp = temp ~/ 10;
    }

    return sum == num;
  }

  int factorialRecursion(int num) {
    if (num < 0) {
      throw ArgumentError('Factorial is not defined for negative numbers.');
    }
    if (num <= 1) return 1;
    return num * factorialRecursion(num - 1);
  }

  BigInt factorial(int num) {
    if (num < 0) {
      throw ArgumentError('Factorial is not defined for negative numbers.');
    }
    if (num <= 1) return BigInt.one;

    BigInt fact = BigInt.one;

    for (int i = 2; i <= num; i++) {
      fact = fact * BigInt.from(i);
    }

    return fact;
  }

  bool isLeapYear(int year) {
    return year % 400 == 0 || (year % 4 == 0 && year % 100 != 0);
  }

  int countDigits(int num) {
    if (num == 0) return 1;
    num = num.abs();
    int count = 0;
    while (num != 0) {
      count++;
      num = num ~/ 10;
    }
    return count;
  }

  int gcd(int a, int b) {
    a = a.abs();
    b = b.abs();
    while (b != 0) {
      int reminder = a % b;
      a = b;
      b = reminder;
    }

    return a;
  }
}
