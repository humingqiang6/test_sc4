import random
import string
import os

def create_and_save_model(input_size, hidden_size=64):
    """
    Creates a PyTorch binary classifier model code, saves it to a randomly named file,
    and returns the filename.
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'

    # Save the model definition to the random file
    with open(random_name, 'w') as f:
        f.write(f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size={hidden_size}):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage:
# model = BinaryClassifier(input_size={input_size}, hidden_size={hidden_size})
''')

    print(f"PyTorch binary classification model saved to {random_name}")
    return random_name

# Create and save the model
if __name__ == "__main__":
    random_filename = create_and_save_model(input_size=20)
    print(f"Model created successfully as: {random_filename}")
    
    # Verify the file was created
    all_files = os.listdir('.')
    py_files = [f for f in all_files if f.endswith('.py') and f != 'generate_binary_classifier.py']
    print(f"Generated Python files: {py_files}")