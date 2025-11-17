package com.example;

import java.util.*;

public class BiometricsClient {
    // Dummy client that simulates calling native C++ library
    public String enroll(byte[] image) {
        if(image == null || image.length==0) throw new IllegalArgumentException("empty image");
        return "java_id_"+image.length;
    }
}
