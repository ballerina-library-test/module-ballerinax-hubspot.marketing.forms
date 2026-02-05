# Contact Us Form

This example demonstrates how to create, update, retrieve, and delete a contact us form using the HubSpot Marketing Forms API. The script creates a form with email, name, phone, and message fields, then performs various operations on it.

## Prerequisites

1. **HubSpot Setup**
   > Refer to the [HubSpot setup guide](https://central.ballerina.io/ballerinax/hubspot.marketing.forms/latest#setup-guide) to obtain the necessary credentials.

2. For this example, create a `Config.toml` file with your credentials:

```toml
clientId = "<Your Client ID>"
clientSecret = "<Your Client Secret>"
refreshToken = "<Your Refresh Token>"
```

## Run the Example

Execute the following command to run the example. The script will print its progress to the console.

```bash
bal run
```

The script will:
1. Create a new contact us form with an email field
2. Update the form to add first name, last name, phone, and message fields
3. Retrieve the form details
4. Delete the form