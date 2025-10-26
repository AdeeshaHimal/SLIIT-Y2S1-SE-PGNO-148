package y2s1.pgno148.movie_reservation_system.user.service;

import org.springframework.stereotype.Service;
import y2s1.pgno148.movie_reservation_system.user.UserException;
import y2s1.pgno148.movie_reservation_system.user.model.User;
import y2s1.pgno148.movie_reservation_system.user.repository.UserRepository;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
public class UserService {

    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    // Registration
    public User registerUser(User user, String confirmPassword, boolean agreeToTerms) {
        if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
            throw new UserException("Email is required");
        }

        if (!user.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            throw new UserException("Invalid email format (e.g., user@gmail.com)");
        }

        if (userRepository.findByEmail(user.getEmail()).isPresent()) {
            throw new UserException("Email already exists");
        }

        if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
            throw new UserException("Password is required");
        }

        if (user.getPassword().length() < 6) {
            throw new UserException("Password must be at least 6 characters long");
        }

        if (!user.getPassword().equals(confirmPassword)) {
            throw new UserException("Passwords do not match");
        }

        if (user.getPhone() == null || user.getPhone().trim().isEmpty()) {
            throw new UserException("Phone number is required");
        }

        if (!agreeToTerms) {
            throw new UserException("You must agree to the Terms and Conditions");
        }

        user.setRole("USER");
        user.setCreatedAt(LocalDateTime.now());

        return userRepository.save(user);
    }

    // Login
    public Optional<User> loginUser(String email, String password) {
        Optional<User> userOpt = userRepository.findByEmail(email);
        if (userOpt.isPresent() && password.equals(userOpt.get().getPassword())) {
            return userOpt;
        }
        return Optional.empty();
    }

    // Profile update
    public void updateProfile(User updatedUser) {
        User existingUser = userRepository.findById(updatedUser.getId())
                .orElseThrow(() -> new UserException("User not found"));

        existingUser.setName(updatedUser.getName());
        existingUser.setPhone(updatedUser.getPhone());

        if (updatedUser.getPassword() != null && !updatedUser.getPassword().isEmpty()) {
            existingUser.setPassword(updatedUser.getPassword());
        }

        userRepository.save(existingUser);
    }

    // Change password
    public void changePassword(Long userId, String currentPassword, String newPassword, String confirmPassword) {
        if (!newPassword.equals(confirmPassword)) throw new UserException("Passwords do not match");

        User user = userRepository.findById(userId).orElseThrow(() -> new UserException("User not found"));

        if (!currentPassword.equals(user.getPassword())) throw new UserException("Current password is incorrect");

        user.setPassword(newPassword);
        userRepository.save(user);
    }

    // Delete profile
    public void deleteUser(Long id) {
        if (!userRepository.existsById(id)) throw new UserException("User not found");
        userRepository.deleteById(id);
    }
}
