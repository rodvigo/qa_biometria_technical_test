#include <vector>
#include <string>
#include <stdexcept>
#include <numeric>
#include <functional>
#include <cmath>
#include "biometrics.h"

std::string enroll(const std::vector<uint8_t>& image) {
    if(image.empty()) throw std::invalid_argument("empty image");
    // simplistic: return length as id
    return "id_" + std::to_string(image.size());
}

std::vector<double> extract_features(const std::vector<uint8_t>& image) {
    if(image.empty()) throw std::invalid_argument("empty image");
    std::vector<double> features(16);
    for(size_t i=0;i<features.size();++i) features[i] = double((image[i % image.size()] + i) % 255) / 255.0;
    return features;
}

double compare(const std::vector<double>& a, const std::vector<double>& b) {
    if(a.size() != b.size()) throw std::invalid_argument("feature length mismatch");
    double s = 0.0;
    for(size_t i=0;i<a.size();++i) s += 1.0 - fabs(a[i]-b[i]); // naive similarity
    return s / a.size();
}
