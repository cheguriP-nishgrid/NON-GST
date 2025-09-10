package org.nishgrid.clienterp.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.mindrot.jbcrypt.BCrypt;
import org.nishgrid.clienterp.model.ClientDetails;
import org.nishgrid.clienterp.repository.ClientDetailsRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
@Slf4j
public class ClientDetailsService {

    private final ClientDetailsRepository repository;
    private final GeoNamesService geoNamesService;

    public ClientDetails save(ClientDetails details) {
        enrichWithGeoNamesIfNeeded(details);

        if (details.getAdminPassword() != null && !details.getAdminPassword().startsWith("$2a$")) {
            String hashedPassword = BCrypt.hashpw(details.getAdminPassword(), BCrypt.gensalt());
            details.setAdminPassword(hashedPassword);
        }

        return repository.save(details);
    }

    private void enrichWithGeoNamesIfNeeded(ClientDetails details) {
        if (details.getPincode() == null || details.getCountry() == null) {
            log.warn("Pincode or country is null. Skipping GeoNames enrichment.");
            return;
        }

        try {
            Map<String, Object> postalData = geoNamesService.getPostalCodeDetails(
                    String.valueOf(details.getPincode()),
                    details.getCountry()
            );

            List<Map<String, Object>> codes = (List<Map<String, Object>>) postalData.get("postalcodes");
            if (codes == null || codes.isEmpty()) {
                log.warn("GeoNames lookup returned no results for pincode {} and country {}. Using user-provided data.",
                        details.getPincode(), details.getCountry());
                return;
            }

            Map<String, Object> firstMatch = codes.get(0);

            if (details.getState() == null || details.getState().isBlank()) {
                details.setState((String) firstMatch.getOrDefault("adminName1", details.getState()));
            }

            if (details.getCity() == null || details.getCity().isBlank()) {
                details.setCity((String) firstMatch.getOrDefault("placeName", details.getCity()));
            }

            log.info("GeoNames enrichment completed: {}", firstMatch);

        } catch (Exception e) {
            log.error("Error during GeoNames enrichment for pincode {} and country {}: {}",
                    details.getPincode(), details.getCountry(), e.getMessage());
        }
    }
}
