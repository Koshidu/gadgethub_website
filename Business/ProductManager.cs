using System.Collections.Generic;

namespace Business
{
    public class Product
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public int Price { get; set; }
    }

    public class ProductManager
    {
        // Hardcoded Products
        public List<Product> GetProducts()
        {
            return new List<Product>
            {
                new Product { ProductId = 1, ProductName = "Smartphone Pro", Price = 700 },
                new Product { ProductId = 2, ProductName = "Wireless Earbuds", Price = 120 },
                new Product { ProductId = 3, ProductName = "Smart Watch", Price = 250 },
                new Product { ProductId = 4, ProductName = "Bluetooth Speaker", Price = 80 },
                new Product { ProductId = 5, ProductName = "Gaming Console", Price = 400 }
            };
        }

        public Product GetProductById(int id)
        {
            return GetProducts().Find(p => p.ProductId == id);
        }
    }
}