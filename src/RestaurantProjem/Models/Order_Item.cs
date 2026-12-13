using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    public class Order_Item
    {
        [Key]
        public int order_item_id { get; set; }

        public int order_id { get; set; }

        public int product_id { get; set; }

        public int quantity { get; set; }
    }
}
