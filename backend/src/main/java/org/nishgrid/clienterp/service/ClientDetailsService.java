package org.nishgrid.clienterp.service;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.mindrot.jbcrypt.BCrypt;
import org.nishgrid.clienterp.model.ClientDetails;
import org.nishgrid.clienterp.repository.ClientDetailsRepository;
import org.nishgrid.clienterp.security.AuthContext;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Slf4j
public class ClientDetailsService {

    private final ClientDetailsRepository repository;
    private final GeoNamesService geoNamesService;

    @Transactional(readOnly = true)
    public Optional<ClientDetails> getMyClientDetails() {
        Integer clientId = AuthContext.getCurrentClientId();
        return repository.findById(clientId);
    }

    public ClientDetails save(ClientDetails details) {
        enrichWithGeoNamesIfNeeded(details);

        String plainPassword = details.getAdminPassword();

        if (details.getId() != null) {

            ClientDetails existing = repository.findById(details.getId()).orElse(null);

            if (existing != null) {
                if (plainPassword == null || plainPassword.isBlank()) {
                    details.setAdminPassword(existing.getAdminPassword());
                } else {
                    String newHashedPassword = BCrypt.hashpw(plainPassword, BCrypt.gensalt());
                    details.setAdminPassword(newHashedPassword);
                }
            } else {
                if (plainPassword != null && !plainPassword.isBlank()) {
                    details.setAdminPassword(BCrypt.hashpw(plainPassword, BCrypt.gensalt()));
                }
            }

        } else {

            if (plainPassword != null && !plainPassword.isBlank()) {
                String newHashedPassword = BCrypt.hashpw(plainPassword, BCrypt.gensalt());
                details.setAdminPassword(newHashedPassword);
            }
        }

        return repository.save(details);
    }

    private void enrichWithGeoNamesIfNeeded(ClientDetails details) {
        if (details.getPincode() == null || details.getCountry() == null) return;
        try {
            Map<String, Object> postalData = geoNamesService.getPostalCodeDetails(
                    String.valueOf(details.getPincode()),
                    details.getCountry()
            );
            List<Map<String, Object>> codes = (List<Map<String, Object>>) postalData.get("postalcodes");
            if (codes == null || codes.isEmpty()) return;
            Map<String, Object> firstMatch = codes.get(0);
            if (details.getState() == null || details.getState().isBlank()) {
                details.setState((String) firstMatch.getOrDefault("adminName1", details.getState()));
            }
            if (details.getCity() == null || details.getCity().isBlank()) {
                details.setCity((String) firstMatch.getOrDefault("placeName", details.getCity()));
            }
        } catch (Exception ignored) {}
    }

    public List<ClientDetails> getAllClients() {
        return repository.findAll();
    }

    public Optional<ClientDetails> getClientById(Integer id) {
        return repository.findById(id);
    }
}