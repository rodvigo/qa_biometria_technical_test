package com.example;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class BiometricsClientTest {

    @Test
    public void enrollReturnsId() {
        BiometricsClient client = new BiometricsClient();
        byte[] img = new byte[64];
        String id = client.enroll(img);
        assertNotNull(id);
        assertTrue(id.startsWith("java_id_"));
    }

    @Test
    public void enrollEmptyThrows() {
        BiometricsClient client = new BiometricsClient();
        assertThrows(IllegalArgumentException.class, () -> client.enroll(new byte[0]));
    }
}
