using Microsoft.EntityFrameworkCore;
using RestaurantProjem.Models;

namespace RestaurantProjem.Data
{
    public class ApplicationDbContext : DbContext
    {
        public ApplicationDbContext(DbContextOptions<ApplicationDbContext> options)
            : base(options)
        {
        }

        // DbSet names match the SQL Server table names
        public DbSet<Product> Product { get; set; }
        public DbSet<Customer> Customer { get; set; }
        public DbSet<DiningTable> DiningTable { get; set; }
        public DbSet<Waiter> Waiter { get; set; }
        public DbSet<Order> Orders { get; set; }
        public DbSet<Order_Item> Order_Item { get; set; }
        public DbSet<Reservation> Reservation { get; set; }
        public DbSet<ArchivedOrders> ArchivedOrders { get; set; }
        public DbSet<ArchivedOrderItems> ArchivedOrderItems { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Product>().Property(p => p.price).HasPrecision(10, 2);
            modelBuilder.Entity<ArchivedOrders>().Property(a => a.total_price).HasPrecision(10, 2);
            modelBuilder.Entity<ArchivedOrderItems>().Property(a => a.price).HasPrecision(10, 2);
        }
    }
}
