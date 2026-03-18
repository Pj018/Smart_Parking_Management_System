package com.smartparking.config;

import com.smartparking.entity.*;
import com.smartparking.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

@Component
public class DatabaseSeeder implements CommandLineRunner {

        @Autowired
        private UserRepository userRepository;

        @Autowired
        private VehicleRepository vehicleRepository;

        @Autowired
        private MallRepository mallRepository;

        @Autowired
        private ParkingFloorRepository floorRepository;

        @Autowired
        private ParkingZoneRepository zoneRepository;

        @Autowired
        private ParkingSlotRepository slotRepository;

        @Autowired
        private BookingRepository bookingRepository;

        @Autowired
        private PaymentRepository paymentRepository;

        @Autowired
        private PasswordEncoder passwordEncoder;

        @Autowired
        private jakarta.persistence.EntityManager entityManager;

        @Override
        @org.springframework.transaction.annotation.Transactional
        public void run(String... args) throws Exception {
                // Ensure ENUM columns are converted to VARCHAR to support new WALLET status
                try {
                    entityManager.createNativeQuery("ALTER TABLE payments MODIFY COLUMN method VARCHAR(50)").executeUpdate();
                    entityManager.createNativeQuery("ALTER TABLE bookings MODIFY COLUMN payment_method VARCHAR(50)").executeUpdate();
                } catch (Exception e) {
                    // Ignore if already VARCHAR or other errors
                }

                if (mallRepository.count() == 0) {
                        seedDatabase();
                }
        }

        private void seedDatabase() {
                // Seed Malls, Floors, Zones, Slots
                Mall mall = new Mall(null, "Nexus Grand Mall", "Velachery, Chennai", "044-12345678");
                mall = mallRepository.save(mall);

                String[] floorNames = { "P1 - Lower Basement", "P2 - Upper Basement", "P3 - Ground Floor" };
                for (int i = 0; i < floorNames.length; i++) {
                        ParkingFloor floor = new ParkingFloor(null, floorNames[i], i + 1, mall, null);
                        floor = floorRepository.save(floor);

                        ParkingZone zoneA = new ParkingZone(null, "A", ZoneType.CAR, floor);
                        ParkingZone zoneB = new ParkingZone(null, "B", ZoneType.CAR, floor);
                        ParkingZone zoneC = new ParkingZone(null, "C", ZoneType.BIKE, floor);

                        zoneA = zoneRepository.save(zoneA);
                        zoneB = zoneRepository.save(zoneB);
                        zoneC = zoneRepository.save(zoneC);

                        seedSlots(zoneA, "A", VehicleType.CAR, 20);
                        seedSlots(zoneB, "B", VehicleType.CAR, 20);
                        seedSlots(zoneC, "C", VehicleType.BIKE, 20);
                }

                // Seed Users
                User admin = new User();
                admin.setName("Mall Admin"); admin.setEmail("admin@nexus.com"); admin.setPassword(passwordEncoder.encode("admin123"));
                admin.setPhone("9999999999"); admin.setRole(Role.ADMIN); admin.setActive(true); admin.setBalance(500.0);

                User operator = new User();
                operator.setName("Suresh Kumar"); operator.setEmail("suresh@nexus.com"); operator.setPassword(passwordEncoder.encode("suresh123"));
                operator.setPhone("8888888888"); operator.setRole(Role.OPERATOR); operator.setActive(true); operator.setBalance(0.0);

                User ravi = new User();
                ravi.setName("Ravi Shankar"); ravi.setEmail("ravi@gmail.com"); ravi.setPassword(passwordEncoder.encode("ravi123"));
                ravi.setPhone("7777777777"); ravi.setRole(Role.USER); ravi.setActive(true); ravi.setBalance(250.0);

                User priya = new User();
                priya.setName("Priya Nair"); priya.setEmail("priya@gmail.com"); priya.setPassword(passwordEncoder.encode("priya123"));
                priya.setPhone("6666666666"); priya.setRole(Role.USER); priya.setActive(true); priya.setBalance(100.0);

                User arjun = new User();
                arjun.setName("Arjun Mehta"); arjun.setEmail("arjun@gmail.com"); arjun.setPassword(passwordEncoder.encode("arjun123"));
                arjun.setPhone("5555555555"); arjun.setRole(Role.USER); arjun.setActive(false); arjun.setBalance(0.0);

                userRepository.save(admin);
                userRepository.save(operator);
                ravi = userRepository.save(ravi);
                priya = userRepository.save(priya);
                arjun = userRepository.save(arjun);

                // Seed Vehicles
                Vehicle raviCar = new Vehicle(null, ravi, "TN-09-AB-1234", VehicleType.CAR, "Maruti Swift", "White");
                Vehicle raviBike = new Vehicle(null, ravi, "TN-09-GH-1111", VehicleType.BIKE, "Honda Activa", "Black");
                Vehicle priyaCar = new Vehicle(null, priya, "TN-22-CD-5678", VehicleType.CAR, "Hyundai i20", "Red");
                Vehicle arjunCar = new Vehicle(null, arjun, "TN-07-EF-9999", VehicleType.CAR, "Toyota Fortuner",
                                "White");

                raviCar = vehicleRepository.save(raviCar);
                raviBike = vehicleRepository.save(raviBike);
                priyaCar = vehicleRepository.save(priyaCar);
                arjunCar = vehicleRepository.save(arjunCar);

                // Seed Bookings
                ParkingSlot a5 = slotRepository.findAll().stream().filter(s -> s.getSlotNumber().equals("A5"))
                                .findFirst()
                                .orElseThrow();
                ParkingSlot b3 = slotRepository.findAll().stream().filter(s -> s.getSlotNumber().equals("B3"))
                                .findFirst()
                                .orElseThrow();
                ParkingSlot a2 = slotRepository.findAll().stream().filter(s -> s.getSlotNumber().equals("A2"))
                                .findFirst()
                                .orElseThrow();
                ParkingSlot c10 = slotRepository.findAll().stream().filter(s -> s.getSlotNumber().equals("C10"))
                                .findFirst()
                                .orElseThrow();

                LocalDateTime t1 = LocalDateTime.now().minusHours(5);

                Booking b1 = new Booking();
                b1.setBookingCode("PKG-20240309-001"); b1.setUser(ravi); b1.setVehicle(raviCar); b1.setSlot(a5); 
                b1.setStartTime(t1); b1.setEndTime(t1.plusHours(4)); b1.setActualEntry(t1); b1.setActualExit(t1.plusHours(4));
                b1.setEstimatedAmount(200.0); b1.setStatus(BookingStatus.COMPLETED); b1.setPaymentMethod(PaymentMethod.UPI);

                Booking b2 = new Booking();
                b2.setBookingCode("PKG-20240309-002"); b2.setUser(priya); b2.setVehicle(priyaCar); b2.setSlot(b3);
                b2.setStartTime(t1); b2.setEndTime(t1.plusHours(2)); b2.setActualEntry(t1); b2.setActualExit(t1.plusHours(2));
                b2.setEstimatedAmount(100.0); b2.setStatus(BookingStatus.COMPLETED); b2.setPaymentMethod(PaymentMethod.CASH);

                Booking b3Obj = new Booking();
                b3Obj.setBookingCode("PKG-20240309-003"); b3Obj.setUser(ravi); b3Obj.setVehicle(raviCar); b3Obj.setSlot(a2);
                b3Obj.setStartTime(LocalDateTime.now().minusHours(2)); b3Obj.setEndTime(LocalDateTime.now().plusHours(1));
                b3Obj.setActualEntry(LocalDateTime.now().minusHours(2)); b3Obj.setEstimatedAmount(150.0);
                b3Obj.setStatus(BookingStatus.ACTIVE);

                Booking b4 = new Booking();
                b4.setBookingCode("PKG-20240309-004"); b4.setUser(priya); b4.setVehicle(priyaCar); b4.setSlot(c10);
                b4.setStartTime(LocalDateTime.now().plusHours(1)); b4.setEndTime(LocalDateTime.now().plusHours(4));
                b4.setEstimatedAmount(150.0); b4.setStatus(BookingStatus.PENDING);

                Booking b5 = new Booking();
                b5.setBookingCode("PKG-20240309-005"); b5.setUser(ravi); b5.setVehicle(raviBike);
                b5.setStartTime(t1); b5.setEndTime(t1.plusHours(2));
                b5.setEstimatedAmount(0.0); b5.setStatus(BookingStatus.CANCELLED);


                bookingRepository.save(b1);
                bookingRepository.save(b2);
                bookingRepository.save(b3Obj);
                bookingRepository.save(b4);
                bookingRepository.save(b5);

                // Update slot statuses
                a5.setStatus(SlotStatus.AVAILABLE);
                b3.setStatus(SlotStatus.AVAILABLE);
                a2.setStatus(SlotStatus.OCCUPIED);
                c10.setStatus(SlotStatus.RESERVED);

                slotRepository.save(a5);
                slotRepository.save(b3);
                slotRepository.save(a2);
                slotRepository.save(c10);

                // Payments for completed
                Payment p1 = new Payment(null, b1, 200.0, PaymentMethod.UPI, PaymentStatus.COMPLETED, t1.plusHours(4),
                                "TXN-001");
                Payment p2 = new Payment(null, b2, 100.0, PaymentMethod.CASH, PaymentStatus.COMPLETED, t1.plusHours(2),
                                "TXN-002");
                paymentRepository.save(p1);
                paymentRepository.save(p2);
        }

        private void seedSlots(ParkingZone zone, String prefix, VehicleType type, int count) {
                for (int i = 1; i <= count; i++) {
                        ParkingSlot slot = new ParkingSlot(null, prefix + i, type, SlotStatus.AVAILABLE, zone);
                        slotRepository.save(slot);
                }
        }
}
