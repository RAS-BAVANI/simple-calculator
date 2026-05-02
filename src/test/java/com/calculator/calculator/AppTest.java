package com.calculator.calculator;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;

public class AppTest {

    App app = new App();

    @Test
    void testAdd() {
        assertEquals(5, app.add(2, 3));
        assertEquals(0, app.add(-2, 2));
    }

    @Test
    void testSub() {
        assertEquals(1, app.sub(3, 2));
        assertEquals(-4, app.sub(2, 6));
    }

    @Test
    void testMul() {
        assertEquals(6, app.mul(2, 3));
        assertEquals(0, app.mul(0, 5));
    }

    @Test
    void testDiv() {
        assertEquals(2, app.div(6, 3));
    }

    @Test
    void testDivByZero() {
        Exception exception = assertThrows(ArithmeticException.class, () -> {
            app.div(5, 0);
        });

        assertEquals("Cannot divide by zero", exception.getMessage());
    }
}