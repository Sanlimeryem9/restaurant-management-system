using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    // Maps to the "Orders" table
    public class Order
    {
        [Key]
        public int order_id { get; set; }

        public int table_id { get; set; }

        public int waiter_id { get; set; }

        public DateTime order_date { get; set; }
    }
}
