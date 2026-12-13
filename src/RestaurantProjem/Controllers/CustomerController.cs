using Microsoft.AspNetCore.Mvc;
using RestaurantProjem.Data;

namespace RestaurantProjem.Controllers
{
    public class CustomerController : Controller
    {
        private readonly ApplicationDbContext _context;

        public CustomerController(ApplicationDbContext context)
        {
            _context = context;
        }

        public IActionResult Login()
        {
            return View();
        }

        [HttpPost]
        public IActionResult Login(string email, string password)
        {
            var customer = _context.Customer
                .FirstOrDefault(x => x.email == email && x.password == password);

            if (customer != null)
            {
                HttpContext.Session.SetString("CustomerName", customer.full_name ?? "");
                return RedirectToAction("Index", "Menu");
            }

            ViewBag.Error = "Email veya şifre yanlış";

            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Remove("CustomerName");
            return RedirectToAction("Index", "Home");
        }
    }
}
