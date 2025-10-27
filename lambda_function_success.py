def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object passed to the Lambda function.
        context: The context object providing runtime information.
        
    Returns:
        A dictionary containing a success message with proper HTTP status code.
    """
    # Create the response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.'
        },
        'headers': {
            'Content-Type': 'application/json'
        }
    }
    
    return response