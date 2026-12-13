using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    public class Waiter
    {
        [Key]
        public int waiter_id { get; set; }

        public string? full_name { get; set; }
    }
}
