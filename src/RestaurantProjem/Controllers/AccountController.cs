using Microsoft.AspNetCore.Mvc;
using RestaurantProjem.Data;
using RestaurantProjem.Models;

namespace RestaurantProjem.Controllers
{
    public class AccountController : Controller
    {
        private readonly ApplicationDbContext _context;

        public AccountController(ApplicationDbContext context)
        {
            _context = context;
        }

        private bool IsAdmin() => HttpContext.Session.GetString("IsAdmin") == "true";

        // ADMIN LOGIN
        public IActionResult AdminLogin()
        {
            return View();
        }

        [HttpPost]
        public IActionResult AdminLogin(string username, string password)
        {
            // Demo credentials for the course project
            if (username == "admin" && password == "123")
            {
                HttpContext.Session.SetString("IsAdmin", "true");
                return RedirectToAction("AdminDashboard");
            }

            ViewBag.Error = "Kullanıcı adı veya şifre yanlış!";

            return View();
        }

        public IActionResult Logout()
        {
            HttpContext.Session.Remove("IsAdmin");
            return RedirectToAction("Index", "Home");
        }

        // ADMIN PANEL: masa takibi (aktif siparişi olan masalar dolu)
        public IActionResult AdminDashboard()
        {
            if (!IsAdmin()) return RedirectToAction("AdminLogin");

            var masalar = _context.DiningTable.OrderBy(x => x.table_id).ToList();

            var doluMasalar = _context.Orders
                .Select(x => x.table_id)
                .Distinct()
                .ToList();

            ViewBag.DoluMasalar = doluMasalar;

            return View(masalar);
        }

        // MASA SİPARİŞLERİ
        public IActionResult TableOrders(int tableId)
        {
            if (!IsAdmin()) return RedirectToAction("AdminLogin");

            var orders =
                (from o in _context.Orders
                 join oi in _context.Order_Item on o.order_id equals oi.order_id
                 join p in _context.Product on oi.product_id equals p.product_id
                 where o.table_id == tableId
                 select new OrderDetail
                 {
                     ProductName = p.product_name,
                     Quantity = oi.quantity,
                     Price = p.price
                 }).ToList();

            ViewBag.TableId = tableId;

            return View(orders);
        }

        // MASAYI KAPAT + ARŞİVLE
        // Aktif siparişler ArchivedOrders / ArchivedOrderItems tablolarına taşınır,
        // satış anındaki fiyat da saklanır.
        [HttpPost]
        public IActionResult CloseTable(int tableId)
        {
            if (!IsAdmin()) return RedirectToAction("AdminLogin");

            var orders = _context.Orders
                .Where(x => x.table_id == tableId)
                .ToList();

            foreach (var order in orders)
            {
                var items = _context.Order_Item
                    .Where(x => x.order_id == order.order_id)
                    .ToList();

                var productIds = items.Select(i => i.product_id).Distinct().ToList();

                var prices = _context.Product
                    .Where(p => productIds.Contains(p.product_id))
                    .ToDictionary(p => p.product_id, p => p.price);

                decimal toplamTutar = items.Sum(i =>
                    (prices.TryGetValue(i.product_id, out var unitPrice) ? unitPrice : 0) * i.quantity);

                var archivedOrder = new ArchivedOrders
                {
                    order_id = order.order_id,
                    table_id = order.table_id,
                    waiter_id = order.waiter_id,
                    total_price = toplamTutar,
                    order_date = order.order_date,
                    closed_date = DateTime.Now
                };

                _context.ArchivedOrders.Add(archivedOrder);
                _context.SaveChanges();

                foreach (var item in items)
                {
                    _context.ArchivedOrderItems.Add(new ArchivedOrderItems
                    {
                        archived_order_id = archivedOrder.archived_order_id,
                        product_id = item.product_id,
                        quantity = item.quantity,
                        price = prices.TryGetValue(item.product_id, out var price) ? price : 0
                    });
                }

                // Aktif siparişleri sil
                _context.Order_Item.RemoveRange(items);
                _context.Orders.Remove(order);
            }

            _context.SaveChanges();

            return RedirectToAction("AdminDashboard");
        }

        // İSTATİSTİKLER (arşivlenmiş siparişlerden)
        public IActionResult Statistics()
        {
            if (!IsAdmin()) return RedirectToAction("AdminLogin");

            var model = new StatisticsViewModel();
            var today = DateTime.Today;

            // Günlük ciro
            model.DailyRevenue = _context.ArchivedOrders
                .Where(x => x.closed_date >= today)
                .Sum(x => x.total_price) ?? 0;

            // Toplam ciro ve sipariş sayısı
            model.TotalRevenue = _context.ArchivedOrders.Sum(x => x.total_price) ?? 0;
            model.TotalOrders = _context.ArchivedOrders.Count();

            // En çok kullanılan masa
            var mostUsedTable = _context.ArchivedOrders
                .AsEnumerable()
                .GroupBy(x => x.table_id)
                .OrderByDescending(x => x.Count())
                .FirstOrDefault();

            model.MostUsedTable = mostUsedTable?.Key;

            // En çok satılan ürün
            model.MostSoldProduct =
                (from item in _context.ArchivedOrderItems
                 join p in _context.Product on item.product_id equals (int?)p.product_id
                 group item by p.product_name into g
                 orderby g.Sum(x => x.quantity) descending
                 select g.Key).FirstOrDefault() ?? "Veri yok";

            // Garson bazlı satış performansı
            model.WaiterSales =
                (from a in _context.ArchivedOrders
                 join w in _context.Waiter on a.waiter_id equals (int?)w.waiter_id
                 group a by w.full_name into g
                 select new WaiterSales
                 {
                     WaiterName = g.Key,
                     OrderCount = g.Count(),
                     TotalSales = g.Sum(x => x.total_price) ?? 0
                 })
                .AsEnumerable()
                .OrderByDescending(x => x.TotalSales)
                .ToList();

            return View(model);
        }
    }
}
