namespace RestaurantProjem.Models
{
    // View model for the reservation list
    public class ReservationListItem
    {
        public int ReservationId { get; set; }

        public string? CustomerName { get; set; }

        public int TableNo { get; set; }

        public DateTime DateTime { get; set; }

        public int GuestCount { get; set; }
    }
}
