import json

def lambda_handler(event, context):
    """
    Lambda function to process files uploaded to S3.
    Triggered by S3 ObjectCreated events.
    """
    print("File uploaded to S3")
    
    # Process each record from the S3 event
    for record in event['Records']:
        bucket = record['s3']['bucket']['name']
        file_key = record['s3']['object']['key']
        file_size = record['s3']['object'].get('size', 'N/A')
        
        print(f"Bucket: {bucket}")
        print(f"File: {file_key}")
        print(f"File Size: {file_size} bytes")
    
    # Return success response
    return {
        'statusCode': 200,
        'body': json.dumps('File processed successfully')
    }
