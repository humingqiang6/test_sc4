using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var response = new { 
                Message = "Data received successfully", 
                ReceivedAt = DateTime.UtcNow,
                Data = data
            };
            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            var response = new { 
                Message = $"Item {id} updated successfully", 
                UpdatedAt = DateTime.UtcNow,
                Id = id,
                Data = data
            };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var response = new { 
                Message = $"Item {id} deleted successfully", 
                DeletedAt = DateTime.UtcNow,
                Id = id
            };
            return Ok(response);
        }
    }
}