import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size=64):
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

def create_and_save_model(input_size, hidden_size=64):
    """
    Creates a binary classifier model, saves it to a randomly named file,
    and returns the filename.
    """
    # Create the model
    model = BinaryClassifier(input_size, hidden_size)
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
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
    
    print(f"Model saved to {random_name}")
    return random_name

# Example usage
if __name__ == "__main__":
    # Create and save model with random filename
    random_filename = create_and_save_model(input_size=10)
    print(f"Binary classification model saved as: {random_filename}")
    
    # Example of how to use the model
    model = BinaryClassifier(input_size=10)
    sample_input = torch.randn(1, 10)  # Batch size of 1, 10 features
    output = model(sample_input)
    print(f"Sample output: {output.item():.4f}")
    print("Model created successfully!")
    
    # List all Python files in the workspace to verify the random file was created
    import os
    py_files = [f for f in os.listdir('.') if f.endswith('.py') and f != 'binary_classifier_model.py']
    print(f"Other Python files in workspace: {py_files}")