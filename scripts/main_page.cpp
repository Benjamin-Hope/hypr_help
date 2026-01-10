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

    for (size_t i = 0; i < data["app_name"].size(); i++) {
      cout << "App Name: " << data["app_name"][i].get<string>() << endl;
      cout << "App Path: " << data["app_path"][i].get<string>() << endl;
      cout << "App Type: " << data["app_type"][i].get<string>() << endl;
      cout << "------------------" << endl;
    }

    return 0;
}
