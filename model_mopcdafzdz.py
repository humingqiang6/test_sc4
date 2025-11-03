import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network for binary classification using PyTorch.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
        
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage
if __name__ == "__main__":
    # Create model instance
    model = BinaryClassifier(10)
    
    # Print model architecture
    print(model)
    
    # Set the model to evaluation mode to avoid batch norm issues with small batches
    model.eval()
    
    # Example forward pass with random input
    sample_input = torch.randn(1, 10)
    output = model(sample_input)
    print(f"Input shape: {sample_input.shape}")
    print(f"Output: {output.item():.4f}")
    print(f"Output probability: {'Positive' if output.item() > 0.5 else 'Negative'}")
    
    # Example with a larger batch to demonstrate training mode compatibility
    model.train()  # Set back to training mode
    batch_input = torch.randn(4, 10)  # Larger batch
    batch_output = model(batch_input)
    print(f"\nBatch input shape: {batch_input.shape}")
    print(f"Batch output shape: {batch_output.shape}")
