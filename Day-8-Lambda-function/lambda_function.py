import json

def lambda_handler(event, context):
    print("RAM STORE Lambda executed successfully!")

    return {
        "statusCode": 200,
        "body": json.dumps("Hello from RAM STORE!")
    }
