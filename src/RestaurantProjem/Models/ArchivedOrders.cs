using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    // Snapshot of an order after its table is closed
    public class ArchivedOrders
    {
        [Key]
        public int archived_order_id { get; set; }

        public int? order_id { get; set; }

        public int? table_id { get; set; }

        public int? waiter_id { get; set; }

        public decimal? total_price { get; set; }

        public DateTime? order_date { get; set; }

        public DateTime? closed_date { get; set; }
    }
}
