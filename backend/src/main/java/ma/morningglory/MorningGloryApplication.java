package ma.morningglory;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
public class MorningGloryApplication {

    public static void main(String[] args) {
        SpringApplication.run(MorningGloryApplication.class, args);
    }
}
