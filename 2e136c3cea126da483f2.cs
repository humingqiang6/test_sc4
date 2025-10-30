using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomlyNamedController : ControllerBase
    {
        private readonly ILogger<RandomlyNamedController> _logger;

        public RandomlyNamedController(ILogger<RandomlyNamedController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var data = new[]
            {
                new { Id = 1, Name = "Item 1", Description = "This is the first item" },
                new { Id = 2, Name = "Item 2", Description = "This is the second item" },
                new { Id = 3, Name = "Item 3", Description = "This is the third item" }
            };
            
            return Ok(data);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be greater than zero");
            }
            
            var item = new { Id = id, Name = $"Item {id}", Description = $"This is item number {id}" };
            
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Create([FromBody] dynamic item)
        {
            _logger.LogInformation("Creating a new item");
            
            var result = new 
            { 
                Success = true, 
                Message = "Item created successfully",
                NewId = new Random().Next(100, 1000)
            };
            
            return CreatedAtAction(nameof(GetById), new { id = result.NewId }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] dynamic item)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be greater than zero");
            }
            
            _logger.LogInformation($"Updating item with ID: {id}");
            
            var result = new 
            { 
                Success = true, 
                Message = $"Item {id} updated successfully",
                UpdatedId = id
            };
            
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be greater than zero");
            }
            
            _logger.LogInformation($"Deleting item with ID: {id}");
            
            var result = new 
            { 
                Success = true, 
                Message = $"Item {id} deleted successfully"
            };
            
            return Ok(result);
        }
    }
}