package y2s1.pgno148.movie_reservation_system.user.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import y2s1.pgno148.movie_reservation_system.user.model.User;

import java.util.List;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByEmail(String email);
    List<User> findByNameContainingIgnoreCase(String name);
    List<User> findByRoleIgnoreCase(String role);
    long countByRole(String role);
}
