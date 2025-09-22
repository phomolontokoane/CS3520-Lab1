#include <iostream>
using namespace std;

int main()
{
    int cattle;
    cout << "U tlo lefa mahali a khomo tse kae?\n";
    cin >> cattle;

    if (cattle < 0)
    {
        cout << "Error! Cannot in any way pay less than zero cattle\n";
    }
    else if (cattle <= 15)
    {
        cout << "Not enough for bohali\n";
    }
    else if (cattle > 15 && cattle <= 30)
    {
        cout << "Small herd\n";
    }
    else
    { // cattle>30
        cout << "Wealthy cattle owner\n";
    }
    return 0;
}
