using System.Text.Json;
using Microsoft.AspNetCore.Mvc;
using RestaurantProjem.Data;
using RestaurantProjem.Models;

namespace RestaurantProjem.Controllers
{
    public class OrderController : Controller
    {
        private const string CartKey = "Cart";

        private readonly ApplicationDbContext _context;

        public OrderController(ApplicationDbContext context)
        {
            _context = context;
        }

        // Sepet her kullanıcı için ayrı, session içinde tutulur
        private List<CartItem> GetCart()
        {
            var json = HttpContext.Session.GetString(CartKey);

            return json == null
                ? new List<CartItem>()
                : JsonSerializer.Deserialize<List<CartItem>>(json) ?? new List<CartItem>();
        }

        private void SaveCart(List<CartItem> cart)
        {
            HttpContext.Session.SetString(CartKey, JsonSerializer.Serialize(cart));
        }

        // SEPET SAYFASI
        public IActionResult Cart()
        {
            ViewBag.Tables = _context.DiningTable.OrderBy(x => x.table_id).ToList();

            return View(GetCart());
        }

        // SEPETE EKLE
        [HttpPost]
        public IActionResult AddToCart(int id)
        {
            var product = _context.Product.FirstOrDefault(x => x.product_id == id);

            if (product != null)
            {
                var cart = GetCart();
                var existing = cart.FirstOrDefault(x => x.ProductId == id);

                if (existing != null)
                {
                    existing.Quantity++;
                }
                else
                {
                    cart.Add(new CartItem
                    {
                        ProductId = product.product_id,
                        ProductName = product.product_name,
                        Price = product.price,
                        Quantity = 1
                    });
                }

                SaveCart(cart);
                TempData["Success"] = $"{product.product_name} sepete eklendi.";
            }

            return RedirectToAction("Index", "Menu");
        }

        // SEPETTEN SİL
        public IActionResult Remove(int id)
        {
            var cart = GetCart();
            var item = cart.FirstOrDefault(x => x.ProductId == id);

            if (item != null)
            {
                cart.Remove(item);
                SaveCart(cart);
            }

            return RedirectToAction("Cart");
        }

        // SİPARİŞİ TAMAMLA: Orders + Order_Item tablolarına kaydeder
        [HttpPost]
        public IActionResult CompleteOrder(int tableId)
        {
            var cart = GetCart();

            if (cart.Count == 0)
            {
                return RedirectToAction("Cart");
            }

            var waiterId = _context.Waiter.Select(x => x.waiter_id).FirstOrDefault();

            var order = new Order
            {
                table_id = tableId,
                waiter_id = waiterId,
                order_date = DateTime.Now
            };

            _context.Orders.Add(order);
            _context.SaveChanges();

            foreach (var item in cart)
            {
                _context.Order_Item.Add(new Order_Item
                {
                    order_id = order.order_id,
                    product_id = item.ProductId,
                    quantity = item.Quantity
                });
            }

            _context.SaveChanges();

            SaveCart(new List<CartItem>());
            TempData["Success"] = "Sipariş başarıyla oluşturuldu!";

            return RedirectToAction("Index", "Menu");
        }
    }
}
