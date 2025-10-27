from fastapi import FastAPI
from pydantic import BaseModel
import random
import string

# Generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Create FastAPI app
app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: str = None

# POST endpoint
@app.post("/items/")
async def create_item(item: Item):
    # Save the item data to a randomly named .py file
    random_filename = generate_random_filename()
    
    with open(f"/workspace/{random_filename}", "w") as file:
        file.write(f"# This file was randomly generated\n")
        file.write(f"item_name = '{item.name}'\n")
        file.write(f"item_description = '{item.description}'\n")
    
    return {
        "message": f"Item '{item.name}' saved successfully",
        "filename": random_filename,
        "description": item.description
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)