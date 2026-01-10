#include <iostream>
#include <fstream>
#include "nlohmann/json.hpp"

using json = nlohmann::json;
using namespace std;

int main(int argc, char* argv[])
{
    if (argc < 2) {
        cerr << "Usage: " << argv[0] << " <json_file>" << endl;
        return 1;
    }

    string jsonFilename = argv[1];
    ifstream jsonFile(jsonFilename);

    if (!jsonFile.is_open()) {
        cerr << "Could not open the JSON file: " << jsonFilename << endl;
        return 1;
    }

    json data = json::parse(jsonFile);

    for (auto& [item, value] : data["help_keys"].items()) {
        cout << "Command: " << item << endl;
        cout << "Description: " << value["description"].get<string>() << endl;
        cout << "Keys: ";
        for (const auto& k : value["keys"]) {
            cout << k.get<string>() << " ";
        }
        cout << endl << "------------------" << endl;
    }

    return 0;
}
