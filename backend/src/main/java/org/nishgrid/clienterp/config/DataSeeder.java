package org.nishgrid.clienterp.config;

import org.nishgrid.clienterp.model.GoldRate;
import org.nishgrid.clienterp.repository.GoldRateRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import java.time.LocalDateTime;

@Component
public class DataSeeder implements CommandLineRunner {

    @Autowired
    private GoldRateRepository goldRateRepository;

    @Override
    public void run(String... args) throws Exception {

        if (goldRateRepository.count() == 0) {
            System.out.println("Seeding initial gold rate data...");
            GoldRate initialRate = new GoldRate();
            initialRate.setDate(LocalDateTime.now());


            initialRate.setRate24k(7150.0);
            initialRate.setRate22k(6620.0);
            initialRate.setRate18k(5430.0);
            initialRate.setRate14k(4310.0);
            initialRate.setRate12k(3575.0);
            initialRate.setRate10k(2980.0);
            initialRate.setRate09k(2680.0);
            initialRate.setFineSilver(95.50);
            initialRate.setSterlingSilver(88.00);
            initialRate.setCoinSilver(81.00);

            goldRateRepository.save(initialRate);
            System.out.println("Initial data seeded successfully.");
        }
    }
}