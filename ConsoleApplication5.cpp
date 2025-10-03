#include <iostream>
using namespace std;

void figure_a(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j <= i) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_b(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j >= i) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_v(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j <= n - i - 1) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_g(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j >= n - i - 1) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_d(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j <= i && j >= n - i - 1) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_e(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j >= i && j <= n - i - 1) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_zh(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j >= i) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_z(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j <= i) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_i(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            if (j <= n - i - 1) cout << "*";
            else cout << " ";
        }
        cout << endl;
    }
}

void figure_k(int n) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            cout << "*";
        }
        cout << endl;
    }
}

int main() {
    int choice, n;
    cout << "Select size of figure: ";
    cin >> n;

    cout << "\nMenu of figures: \n";
    cout << "1 - a\n2 - б\n3 - в\n4 - г\n5 - д\n6 - е\n7 - ж\n8 - з\n9 - и\n10 - к\n";
    cout << "Your choice: ";
    cin >> choice;

    switch (choice) {
    case 1: figure_a(n); break;
    case 2: figure_b(n); break;
    case 3: figure_v(n); break;
    case 4: figure_g(n); break;
    case 5: figure_d(n); break;
    case 6: figure_e(n); break;
    case 7: figure_zh(n); break;
    case 8: figure_z(n); break;
    case 9: figure_i(n); break;
    case 10: figure_k(n); break;
    default: cout << "Wrong choice!\n";
    }
    return 0;
}

