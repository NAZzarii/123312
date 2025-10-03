#include <iostream>
using namespace std;

void chessBoard(int size, int cells) {
    for (int row = 0; row < cells; row++) {
        for (int i = 0; i < size; i++) {
            for (int col = 0; col < cells; col++) {
                for (int j = 0; j < size; j++) {
                    if ((row + col) % 2 == 0) cout << "*";
                    else cout << "-";
                }
            }
            cout << endl;
        }
    }
}

int main3() {
    int choice;
    do {
        cout << "\nћеню:\n";
        cout << "1 - Ўахова дошка\n";
        cout << "0 - ¬их≥д\n";
        cout << "¬аш виб≥р: ";
        cin >> choice;

        if (choice == 1) {
            int size, cells;
            cout << "¬вед≥ть розм≥р кл≥тинки: ";
            cin >> size;
            cout << "¬вед≥ть к≥льк≥сть кл≥тин по горизонтал≥/вертикал≥: ";
            cin >> cells;
            chessBoard(size, cells);
        }
    } while (choice != 0);

    return 0;
}
