#pragma once
#include <vector>
#include <string>
#include <cstdint>

std::string enroll(const std::vector<uint8_t>& image);
std::vector<double> extract_features(const std::vector<uint8_t>& image);
double compare(const std::vector<double>& a, const std::vector<double>& b);
