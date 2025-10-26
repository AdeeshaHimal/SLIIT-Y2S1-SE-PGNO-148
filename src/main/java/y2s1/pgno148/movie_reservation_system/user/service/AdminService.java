package y2s1.pgno148.movie_reservation_system.user.service;

import org.springframework.stereotype.Service;
import y2s1.pgno148.movie_reservation_system.user.UserException;
import y2s1.pgno148.movie_reservation_system.user.model.User;
import y2s1.pgno148.movie_reservation_system.user.repository.UserRepository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class AdminService {

    private final UserRepository userRepository;

    public AdminService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    // List all users or by role
    public List<User> getUsersByRole(String role) {
        if (role == null || role.equalsIgnoreCase("all")) return userRepository.findAll();
        return userRepository.findByRoleIgnoreCase(role);
    }

    // Search users by name
    public List<User> searchUsers(String query) {
        return userRepository.findByNameContainingIgnoreCase(query);
    }

    // Create user with role
    public User createUser(User user, String confirmPassword) {
        if (!user.getPassword().equals(confirmPassword)) throw new UserException("Passwords do not match");
        if (userRepository.findByEmail(user.getEmail()).isPresent()) throw new UserException("Email already exists");

        user.setCreatedAt(LocalDateTime.now());
        if (user.getRole() == null || user.getRole().isEmpty()) user.setRole("USER");

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            long count = userRepository.countByRole("ADMIN");
            user.setAdminId("A" + (count + 1));
        }

        return userRepository.save(user);
    }

    // Update user
    public void updateUser(User updatedUser) {
        User existingUser = userRepository.findById(updatedUser.getId())
                .orElseThrow(() -> new UserException("User not found"));

        existingUser.setName(updatedUser.getName());
        existingUser.setPhone(updatedUser.getPhone());

        // Admin can update role & password
        if (updatedUser.getPassword() != null && !updatedUser.getPassword().isEmpty()) {
            existingUser.setPassword(updatedUser.getPassword());
        }

        if (updatedUser.getRole() != null && !updatedUser.getRole().isEmpty()) {
            existingUser.setRole(updatedUser.getRole());
        }

        userRepository.save(existingUser);
    }

    // Delete user
    public void deleteUser(Long id) {
        if (!userRepository.existsById(id)) throw new UserException("User not found");
        userRepository.deleteById(id);
    }

    // Find by ID
    public Optional<User> findUserById(Long id) {
        return userRepository.findById(id);
    }

    // Dashboard Count
    public int countUsers() {
        return (int) userRepository.count();
    }
}

