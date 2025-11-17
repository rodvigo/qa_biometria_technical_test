#include <gtest/gtest.h>
#include "biometrics.h"

TEST(EnrollTest, HandlesValidImage) {
    std::vector<uint8_t> img(128, 42);
    EXPECT_NO_THROW({
        auto id = enroll(img);
        EXPECT_FALSE(id.empty());
    });
}

TEST(ExtractTest, FeatureLength) {
    std::vector<uint8_t> img(10, 7);
    auto f = extract_features(img);
    EXPECT_EQ(f.size(), 16);
}

TEST(CompareTest, SimilarityBounds) {
    std::vector<uint8_t> img1(10, 1);
    std::vector<uint8_t> img2(10, 2);
    auto a = extract_features(img1);
    auto b = extract_features(img2);
    double s = compare(a,b);
    EXPECT_GE(s, 0.0);
    EXPECT_LE(s, 1.0);
}
