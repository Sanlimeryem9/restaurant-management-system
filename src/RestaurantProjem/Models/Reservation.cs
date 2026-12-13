using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace RestaurantProjem.Models
{
    public class Reservation
    {
        [Key]
        public int reservation_id { get; set; }

        public int customer_id { get; set; }

        public int table_id { get; set; }

        [Column("date_time")]
        public DateTime reservation_date { get; set; }

        public int guest_count { get; set; }
    }
}
