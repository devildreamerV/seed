#include "core/log.hpp"
#include <iostream>

namespace core {

void log(const std::string& msg) {
    std::cout << "[core] " << msg << std::endl;
}

}