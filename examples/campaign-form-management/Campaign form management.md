# Campaign Form Management

This example demonstrates how to create, audit, and optimize HubSpot marketing forms for campaign lead capture using automated insights from existing form analysis.

## Prerequisites

1. **HubSpot Setup**
   > Refer the [HubSpot setup guide](https://central.ballerina.io/ballerinax/hubspot.marketing.forms/latest#setup-guide) here.

2. For this example, create a `Config.toml` file with your credentials:

```toml
accessToken = "<Your Access Token>"
```

## Run the example

Execute the following command to run the example. The script will print its progress to the console.

```shell
bal run
```

The script will:
1. Create a new product launch lead capture form
2. Retrieve and audit all existing forms for insights
3. Update the new form with additional fields based on audit findings
4. Display a comprehensive summary of the form management process