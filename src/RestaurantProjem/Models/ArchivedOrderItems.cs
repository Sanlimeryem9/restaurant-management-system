using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    // Products of an archived order, with the price at the time of sale
    public class ArchivedOrderItems
    {
        [Key]
        public int archived_item_id { get; set; }

        public int? archived_order_id { get; set; }

        public int? product_id { get; set; }

        public int? quantity { get; set; }

        public decimal? price { get; set; }
    }
}
