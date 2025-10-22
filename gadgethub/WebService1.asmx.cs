using System.Collections.Generic;
using System.Web.Services;
using Business;

namespace gadgethub
{
    /// <summary>
    /// Summary description for WebService1
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [System.Web.Script.Services.ScriptService] // enable JS calls if needed
    public class WebService1 : WebService
    {
        [WebMethod]
        public string HelloWorld()
        {
            return "Hello World";
        }

        [WebMethod]
        public List<Product> GetProducts()
        {
            ProductManager pm = new ProductManager();
            return pm.GetProducts();
        }

        [WebMethod]
        public Product GetProductById(int id)
        {
            ProductManager pm = new ProductManager();
            return pm.GetProductById(id);
        }
    }
}