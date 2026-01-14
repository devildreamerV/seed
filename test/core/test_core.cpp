#include "core/app.hpp"
#include "core/log.hpp"

int main() {
    core::log("Running core test");

    core::App app;
    app.run();

    core::log("Core test finished");
    return 0;
}
