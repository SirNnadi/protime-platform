
using Microsoft.AspNetCore.Mvc;
using ProTime.Api.Models;

namespace ProTime.Api.Controllers;

[ApiController]
[Route("api/[controller]")]
public class CustomersController : ControllerBase
{
    private static readonly List<Customer> Customers = new()
    {
        new Customer
        {
            Id = 1,
            Name = "Summit Consulting",
            Industry = "Consulting",
            Email = "contact@example.com",
            IsActive = true
        },
        new Customer
        {
            Id = 2,
            Name = "Atlas Engineering",
            Industry = "Engineering",
            Email = "atlas@example.com",
            IsActive = true
        },
        new Customer
        {
            Id = 3,
            Name = "Vertex Technologies",
            Industry = "Information Technology",
            Email = "vertex@example.com",
            IsActive = true
        }
    };

    [HttpGet]
    public ActionResult<IEnumerable<Customer>> GetCustomers()
    {
        return Ok(Customers);
    }

    [HttpGet("{id}")]
    public ActionResult<Customer> GetCustomer(int id)
    {
        var customer = Customers.FirstOrDefault(c => c.Id == id);

        if (customer == null)
        {
            return NotFound();
        }

        return Ok(customer);
    }
}
