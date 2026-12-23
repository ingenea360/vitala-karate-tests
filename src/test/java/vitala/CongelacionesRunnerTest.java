package vitala;

import com.intuit.karate.core.MockServer;
import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;

class CongelacionesRunnerTest {

    static MockServer server;

    @BeforeAll
    static void beforeAll() {
        server = MockServer.feature("classpath:mock/vitala-mock.feature").http(0).build();
        System.setProperty("karate.baseUrl", "http://localhost:" + server.getPort());
    }

    @AfterAll
    static void afterAll() {
        if (server != null) {
            server.stop();
        }
    }

    @Karate.Test
    Karate testCongelaciones() {
        return Karate.run("classpath:features/congelaciones.feature");
    }
}