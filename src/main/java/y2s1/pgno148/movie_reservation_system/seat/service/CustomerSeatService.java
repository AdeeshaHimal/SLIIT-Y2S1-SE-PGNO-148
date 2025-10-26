package y2s1.pgno148.movie_reservation_system.seat.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import y2s1.pgno148.movie_reservation_system.seat.model.CustomerSeat;
import y2s1.pgno148.movie_reservation_system.seat.repository.CustomerSeatRepository;

import java.util.List;

@Service
public class CustomerSeatService {

    private final CustomerSeatRepository repository;

    public CustomerSeatService(CustomerSeatRepository repository) {
        this.repository = repository;
    }

    /** Fetch all booked seats for a given schedule */
    public List<CustomerSeat> getBookedSeats(int scheduleId) {
        return repository.findByScheduleId(scheduleId);
    }

    /** Fetch all seats for a given schedule (alias for JSP use) */
    public List<CustomerSeat> getSeatsForSchedule(int scheduleId) {
        return repository.findByScheduleId(scheduleId); // ✅ fixed
    }

    /** Book a single seat for a specific schedule and customer */
    @Transactional
    public void bookSeat(int scheduleId, int seatNumber, String customerName) {
        CustomerSeat seat = new CustomerSeat();
        seat.setScheduleId(scheduleId);
        seat.setSeatNumber(seatNumber);
        seat.setCustomerName(customerName);
        repository.save(seat);
    }

    /** Book multiple seats (optional helper for bulk bookings) */
    @Transactional
    public void bookSeats(int scheduleId, List<Integer> seatNumbers, String customerName) {
        for (int seatNum : seatNumbers) {
            bookSeat(scheduleId, seatNum, customerName);
        }
    }
}

