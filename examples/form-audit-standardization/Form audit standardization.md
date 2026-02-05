# Form Audit Standardization

This example demonstrates how to audit existing HubSpot forms and create a standardized contact form template to ensure consistency across all lead capture forms in your marketing campaigns.

## Prerequisites

1. **HubSpot Setup**
   > Refer to the [HubSpot setup guide](https://central.ballerina.io/ballerinax/hubspot.marketing.forms/latest#setup-guide) to obtain the necessary credentials.

2. For this example, create a `Config.toml` file with your credentials:

```toml
accessToken = "<Your Access Token>"
```

## Run the Example

Execute the following command to run the example. The script will audit your existing forms and create a standardized template.

```bash
bal run
```

The script will:
1. Retrieve and audit all existing HubSpot forms
2. Display form details including names, IDs, creation dates, and field counts
3. Create a standardized contact form template with consistent fields and styling
4. Provide a summary of the standardization process and next steps