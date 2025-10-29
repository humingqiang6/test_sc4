import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): The runtime information of the Lambda function
    
    Returns:
    dict: A response object containing status code and success message
    """
    # Create a success response
    response = {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "ok"
        }),
        "headers": {
            "Content-Type": "application/json"
        }
    }
    
    return response


# Example usage (this would normally be handled by AWS Lambda infrastructure)
if __name__ == "__main__":
    # Simulate a Lambda invocation
    test_event = {}
    test_context = type('Context', (), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))