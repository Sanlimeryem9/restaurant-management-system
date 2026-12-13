using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    public class Customer
    {
        [Key]
        public int customer_id { get; set; }

        public string? full_name { get; set; }

        public string? phone { get; set; }

        public string? email { get; set; }

        public string? password { get; set; }
    }
}
