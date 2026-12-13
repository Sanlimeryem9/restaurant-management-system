namespace RestaurantProjem.Models
{
    // View model: one product line of a table's active order
    public class OrderDetail
    {
        public string? ProductName { get; set; }

        public int Quantity { get; set; }

        public decimal Price { get; set; }
    }
}
