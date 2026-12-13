using Microsoft.AspNetCore.Mvc;
using RestaurantProjem.Data;

namespace RestaurantProjem.Controllers
{
    public class MenuController : Controller
    {
        private readonly ApplicationDbContext _context;

        public MenuController(ApplicationDbContext context)
        {
            _context = context;
        }

        // MENÜ: ürünler kategoriye göre sıralı
        public IActionResult Index()
        {
            var products = _context.Product
                .OrderBy(x => x.category_name)
                .ThenBy(x => x.product_name)
                .ToList();

            return View(products);
        }
    }
}
