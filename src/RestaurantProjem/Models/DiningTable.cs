using System.ComponentModel.DataAnnotations;

namespace RestaurantProjem.Models
{
    public class DiningTable
    {
        [Key]
        public int table_id { get; set; }

        public int table_no { get; set; }

        public int capacity { get; set; }
    }
}
