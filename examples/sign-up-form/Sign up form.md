# Sign Up Form Management

This example demonstrates how to create, update, retrieve, and delete HubSpot marketing forms using the Ballerina HubSpot Marketing Forms connector. The script creates a sign-up form with email field, updates it to include additional fields (first name, last name, phone, and address), retrieves the form details, and finally deletes the form.

## Prerequisites

1. **HubSpot Setup**
   > Refer the [HubSpot setup guide](https://central.ballerina.io/ballerinax/hubspot.marketing.forms/latest#setup-guide) here.

2. For this example, create a `Config.toml` file with your credentials:

```toml
clientId = "<Your Client ID>"
clientSecret = "<Your Client Secret>"
refreshToken = "<Your Refresh Token>"
```

## Run the Example

Execute the following command to run the example. The script will print its progress to the console.

```shell
bal run
```

The script will:
1. Create a new sign-up form with an email field
2. Update the form to add first name, last name, phone number, and address fields
3. Retrieve and display the form creation details
4. Delete the created form and confirm the deletion