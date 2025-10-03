#include <iostream>
#include <cmath>
using namespace std;

void analyzeNumber(long long n) {
    int digits = 0, sum = 0, zeros = 0;
    long long temp = abs(n);

    if (temp == 0) { 
        cout << "Кількість цифр: 1\n";
        cout << "Сума цифр: 0\n";
        cout << "Середнє арифметичне: 0\n";
        cout << "Кількість нулів: 1\n";
        return;
    }

    while (temp > 0) {
        int d = temp % 10;
        sum += d;
        if (d == 0) zeros++;
        digits++;
        temp /= 10;
    }

    cout << "Кількість цифр: " << digits << endl;
    cout << "Сума цифр: " << sum << endl;
    cout << "Середнє арифметичне: " << (double)sum / digits << endl;
    cout << "Кількість нулів: " << zeros << endl;
}

int main1() {
    long long n;
    int choice;
    do {
        cout << "\nМеню:\n";
        cout << "1 - Аналіз числа\n";
        cout << "0 - Вихід\n";
        cout << "Ваш вибір: ";
        cin >> choice;

        if (choice == 1) {
            cout << "Введіть число: ";
            cin >> n;
            analyzeNumber(n);
        }

    } while (choice != 0);

    return 0;
}
