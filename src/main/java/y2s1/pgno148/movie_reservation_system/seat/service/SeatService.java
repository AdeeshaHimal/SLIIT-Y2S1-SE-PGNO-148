package y2s1.pgno148.movie_reservation_system.seat.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import y2s1.pgno148.movie_reservation_system.seat.model.HallSeatLayout;
import y2s1.pgno148.movie_reservation_system.seat.model.SeatCategory;
import y2s1.pgno148.movie_reservation_system.seat.repository.*;

import y2s1.pgno148.movie_reservation_system.movie.model.Schedule;
import y2s1.pgno148.movie_reservation_system.movie.service.ScheduleService;

import java.util.List;

@Service
public class SeatService {

    private final HallSeatLayoutRepository layoutRepo;
    private final SeatCategoryRepository categoryRepo;
    private final CustomerSeatRepository seatRepo;
    private final ScheduleService scheduleService; // ✅ add this

    public SeatService(HallSeatLayoutRepository layoutRepo,
                       SeatCategoryRepository categoryRepo,
                       CustomerSeatRepository seatRepo,
                       ScheduleService scheduleService) {  // ✅ include
        this.layoutRepo = layoutRepo;
        this.categoryRepo = categoryRepo;
        this.seatRepo = seatRepo;
        this.scheduleService = scheduleService;
    }

    public List<HallSeatLayout> getAllLayouts() {
        return layoutRepo.findAll();
    }

    public HallSeatLayout getLayoutById(int id) {
        return layoutRepo.findById(id).orElse(null);
    }

    public List<SeatCategory> getSeatCategories(int layoutId) {
        return categoryRepo.findByLayout_LayoutId(layoutId);
    }

    @Transactional
    public HallSeatLayout saveLayout(HallSeatLayout layout) {
        return layoutRepo.save(layout);
    }

    @Transactional
    public void updateLayout(HallSeatLayout updatedLayout) {
        HallSeatLayout existing = getLayoutById(updatedLayout.getLayoutId());
        if (existing != null) {
            existing.setLayoutName(updatedLayout.getLayoutName());
            existing.setDescription(updatedLayout.getDescription());
            existing.setRows(updatedLayout.getRows());
            existing.setColumns(updatedLayout.getColumns());
            existing.setTotalSeats(updatedLayout.getTotalSeats());
            layoutRepo.save(existing);
        }
    }

    @Transactional
    public void deleteLayout(int layoutId) {
        layoutRepo.deleteById(layoutId);
    }

    @Transactional
    public HallSeatLayout createLayout(String layoutName, String description, int rows, int columns, int totalSeats) {
        HallSeatLayout layout = new HallSeatLayout();
        layout.setLayoutName(layoutName);
        layout.setDescription(description);
        layout.setRows(rows);
        layout.setColumns(columns);
        layout.setTotalSeats(totalSeats);
        return layoutRepo.save(layout);
    }

    @Transactional
    public SeatCategory saveCategory(SeatCategory category) {
        return categoryRepo.save(category);
    }

    @Transactional
    public void deleteCategoriesByLayoutId(int layoutId) {
        categoryRepo.deleteByLayout_LayoutId(layoutId);
    }

    // ✅ Simplified: Get layout directly from schedule
    public HallSeatLayout getLayoutByScheduleId(int scheduleId) {
        Schedule schedule = scheduleService.getScheduleById(scheduleId);
        if (schedule != null) {
            return schedule.getLayout();
        }
        return null;
    }

    // ✅ Simplified price lookup
    @Transactional(readOnly = true)
    public double getSeatPrice(int scheduleId, int seatNumber) {
        var layout = getLayoutByScheduleId(scheduleId);
        if (layout == null) return 0.0;

        var categories = getSeatCategories(layout.getLayoutId());
        if (categories.isEmpty()) return 0.0;

        return categories.get(0).getPriceLKR();
    }
}
