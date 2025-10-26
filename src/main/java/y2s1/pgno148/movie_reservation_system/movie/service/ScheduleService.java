package y2s1.pgno148.movie_reservation_system.movie.service;

import y2s1.pgno148.movie_reservation_system.movie.model.Schedule;
import y2s1.pgno148.movie_reservation_system.movie.repository.ScheduleRepository;
import org.springframework.stereotype.Service;

import java.util.List;


@Service
public class ScheduleService {

    private final ScheduleRepository scheduleRepository;

    public ScheduleService(ScheduleRepository scheduleRepository) {
        this.scheduleRepository = scheduleRepository;
    }

    public List<Schedule> getAllSchedules() {
        return scheduleRepository.findAll();
    }

    public Schedule getScheduleById(int id) {
        return scheduleRepository.findById(id).orElse(null);
    }

    public List<Schedule> getSchedulesByMovie(int movieId) {
        return scheduleRepository.findByMovie_MovieId(movieId);
    }

    public Schedule saveSchedule(Schedule schedule) {
        return scheduleRepository.save(schedule);
    }

    public void deleteSchedule(int id) {
        scheduleRepository.deleteById(id);
    }

}
