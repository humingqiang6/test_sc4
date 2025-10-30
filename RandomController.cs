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
            var randomValues = new[]
            {
                new { Id = 1, Name = "Random Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Random Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Random Item 3", Value = new Random().Next(1, 100) }
            };
            
            return Ok(randomValues);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }
            
            var randomItem = new 
            { 
                Id = id, 
                Name = $"Random Item {id}", 
                Value = new Random().Next(1, 100) 
            };
            
            return Ok(randomItem);
        }

        [HttpPost]
        public IActionResult Create([FromBody] object data)
        {
            // In a real application, you would validate and process the input data
            _logger.LogInformation("Creating a new random item");
            
            var result = new 
            { 
                Success = true, 
                Message = "Random item created successfully",
                Id = new Random().Next(100, 1000)
            };
            
            return CreatedAtAction(nameof(GetById), new { id = result.Id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }
            
            _logger.LogInformation($"Updating random item with ID: {id}");
            
            var result = new 
            { 
                Success = true, 
                Message = $"Random item {id} updated successfully",
                Id = id
            };
            
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }
            
            _logger.LogInformation($"Deleting random item with ID: {id}");
            
            var result = new 
            { 
                Success = true, 
                Message = $"Random item {id} deleted successfully"
            };
            
            return Ok(result);
        }
    }
}