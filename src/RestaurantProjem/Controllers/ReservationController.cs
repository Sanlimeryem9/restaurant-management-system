using Microsoft.AspNetCore.Mvc;
using RestaurantProjem.Data;
using RestaurantProjem.Models;

namespace RestaurantProjem.Controllers
{
    public class ReservationController : Controller
    {
        private readonly ApplicationDbContext _context;

        public ReservationController(ApplicationDbContext context)
        {
            _context = context;
        }

        // REZERVASYON LİSTESİ (yalnızca admin)
        public IActionResult Index()
        {
            if (HttpContext.Session.GetString("IsAdmin") != "true")
            {
                return RedirectToAction("AdminLogin", "Account");
            }

            var reservations =
                (from r in _context.Reservation
                 join c in _context.Customer on r.customer_id equals c.customer_id
                 join t in _context.DiningTable on r.table_id equals t.table_id
                 orderby r.reservation_date descending
                 select new ReservationListItem
                 {
                     ReservationId = r.reservation_id,
                     CustomerName = c.full_name,
                     TableNo = t.table_id,
                     DateTime = r.reservation_date,
                     GuestCount = r.guest_count
                 }).ToList();

            return View(reservations);
        }
    }
}
