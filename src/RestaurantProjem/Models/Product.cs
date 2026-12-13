using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    public class Product
    {
        [Key]
        public int product_id { get; set; }

        public string? product_name { get; set; }

        public decimal price { get; set; }

        public string? category_name { get; set; }
    }
}
