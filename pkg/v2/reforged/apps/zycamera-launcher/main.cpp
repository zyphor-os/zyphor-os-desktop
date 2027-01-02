#include <cerrno>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#include <unistd.h>

// The user's choice: $ZYCAMERA_APP, then ~/.config/zycamera/app
static std::string userChoice()
{
    if (const char* env = std::getenv("ZYCAMERA_APP"); env && *env)
        return env;

    std::string app;
    if (const char* home = std::getenv("HOME"))
    {
        std::ifstream file(std::string(home) + "/.config/zycamera/app");
        std::getline(file, app);
    }
    return app;
}

int main(int argc, char* argv[])
{
    (void)argc;

    // Order: user's choice, guvcview (default), then other known apps
    std::vector<std::string> apps = {"guvcview", "cheese", "snapshot", "kamoso"};
    const std::string choice = userChoice();
    if (!choice.empty())
        apps.insert(apps.begin(), choice);

    for (const std::string& app : apps)
    {
        std::string name = app;
        argv[0] = name.data();

        // Searches PATH (or uses a full path) and returns only on failure
        execvp(name.c_str(), argv);

        if (app == choice || errno != ENOENT)
            std::cerr << "Warning: cannot launch " << app << ": "
                      << std::strerror(errno) << "\n";
    }

    std::cerr << "Error: no camera app could be launched.\n"
              << "Install one with: sudo apt install guvcview\n";
    return 1;
}