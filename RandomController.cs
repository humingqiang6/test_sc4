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
            var randomValue = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                CreatedAt = DateTime.UtcNow
            };
            
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var randomValue = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble()
            };

            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new
            {
                Input = input,
                ProcessedAt = DateTime.UtcNow,
                RandomId = new Random().Next(1, 1000)
            };

            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var result = new
            {
                Id = id,
                UpdatedInput = input,
                UpdatedAt = DateTime.UtcNow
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

            _logger.LogInformation($"Deleting item with ID: {id}");

            return NoContent();
        }
    }

    public class RandomInputModel
    {
        public string? Name { get; set; }
        public int Value { get; set; }
        public DateTime? Date { get; set; }
    }
}