namespace RestaurantProjem.Models
{
    public class StatisticsViewModel
    {
        public decimal DailyRevenue { get; set; }

        public decimal TotalRevenue { get; set; }

        public int TotalOrders { get; set; }

        public int? MostUsedTable { get; set; }

        public string? MostSoldProduct { get; set; }

        public List<WaiterSales> WaiterSales { get; set; } = new();
    }

    public class WaiterSales
    {
        public string? WaiterName { get; set; }

        public int OrderCount { get; set; }

        public decimal TotalSales { get; set; }
    }
}
