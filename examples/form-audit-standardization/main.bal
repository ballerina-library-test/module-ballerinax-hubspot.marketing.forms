import ballerina/io;
import ballerinax/hubspot.marketing.forms;

configurable string accessToken = ?;

public function main() returns error? {
    
    forms:ConnectionConfig config = {
        auth: {
            token: accessToken
        }
    };
    
    forms:Client hubspotClient = check new (config);
    
    io:println("=== HubSpot Forms Audit and Standardization ===\n");
    
    io:println("1. Retrieving all existing forms for audit...");
    
    forms:CollectionResponseFormDefinitionBaseForwardPaging existingForms = check hubspotClient->/marketing/v3/forms.get(formTypes = ["hubspot"], archived = false, 'limit = 50);
    
    io:println(string `Found ${existingForms.results.length()} forms to audit:`);
    
    foreach forms:FormDefinitionBase form in existingForms.results {
        io:println(string `- Form: ${form.name} (ID: ${form.id})`);
        io:println(string `  Created: ${form.createdAt}`);
        io:println(string `  Field Groups: ${form.fieldGroups.length()}`);
        
        int totalFields = 0;
        foreach forms:FieldGroup fieldGroup in form.fieldGroups {
            totalFields += fieldGroup.fields.length();
        }
        io:println(string `  Total Fields: ${totalFields}`);
        io:println("");
    }
    
    io:println("2. Creating standardized contact form template...");
    
    forms:FieldGroupFields firstNameField = {
        fieldType: "single_line_text",
        name: "firstname",
        label: "First Name",
        required: true,
        hidden: false,
        objectTypeId: "0-1",
        useDefaultProperties: true
    };
    
    forms:FieldGroupFields lastNameField = {
        fieldType: "single_line_text", 
        name: "lastname",
        label: "Last Name",
        required: true,
        hidden: false,
        objectTypeId: "0-1",
        useDefaultProperties: true
    };
    
    forms:FieldGroupFields emailField = {
        fieldType: "single_line_text",
        name: "email",
        label: "Email Address",
        required: true,
        hidden: false,
        objectTypeId: "0-1",
        useDefaultProperties: true
    };
    
    forms:FieldGroupFields companyField = {
        fieldType: "single_line_text",
        name: "company",
        label: "Company Name", 
        required: false,
        hidden: false,
        objectTypeId: "0-1",
        useDefaultProperties: true
    };
    
    forms:FieldGroupFields phoneField = {
        fieldType: "single_line_text",
        name: "phone",
        label: "Phone Number",
        required: false,
        hidden: false,
        objectTypeId: "0-1",
        useDefaultProperties: true
    };
    
    forms:FieldGroupFields[] standardFields = [firstNameField, lastNameField, emailField, companyField, phoneField];
    
    forms:FieldGroup standardFieldGroup = {
        groupType: "default_group",
        richTextType: "text",
        richText: "Please fill out all required fields to get in touch with our team.",
        fields: standardFields
    };
    
    forms:HubSpotFormConfiguration standardConfig = {
        createNewContactForNewEmail: true,
        editable: true,
        allowLinkToResetKnownValues: false,
        archivable: true,
        cloneable: true,
        notifyContactOwner: false,
        notifyRecipients: [""],
        prePopulateKnownValues: true,
        recaptchaEnabled: false,
        postSubmitAction: {
            'type: "redirect_url",
            value: "https://www.example.com/thank-you"
        },
        language: "en"
    };
    
    forms:LegalConsentOptionsNone legalConsent = {
        'type: "none"
    };
    
    forms:FormStyle formStyle = {
        backgroundColor: "#ffffff",
        fontFamily: "Arial, sans-serif",
        labelTextColor: "#33475b",
        labelTextSize: "14px",
        helpTextColor: "#7c98b6",
        helpTextSize: "12px",
        submitColor: "#ff7a59",
        submitFontColor: "#ffffff",
        submitSize: "16px",
        backgroundWidth: "100%",
        legalConsentTextColor: "#7c98b6",
        legalConsentTextSize: "12px",
        submitAlignment: "left"
    };
    
    forms:FormDisplayOptions displayOptions = {
        renderRawHtml: false,
        cssClass: "standard-contact-form",
        theme: "default_style",
        submitButtonText: "Submit",
        style: formStyle
    };
    
    forms:FormDefinitionCreateRequestBase standardFormRequest = {
        name: "Standardized Contact Form Template",
        createdAt: "",
        archived: false,
        fieldGroups: [standardFieldGroup],
        formType: "hubspot",
        configuration: standardConfig,
        legalConsentOptions: legalConsent,
        updatedAt: "",
        displayOptions: displayOptions
    };
    
    forms:FormDefinitionBase newStandardForm = check hubspotClient->/marketing/v3/forms.post(standardFormRequest);
    
    io:println("✅ Successfully created standardized contact form template!");
    io:println(string `Form Name: ${newStandardForm.name}`);
    io:println(string `Form ID: ${newStandardForm.id}`);
    io:println(string `Created At: ${newStandardForm.createdAt}`);
    
    io:println("\n=== Standardization Summary ===");
    io:println("Standard Fields Implemented:");
    io:println("- First Name (required)");
    io:println("- Last Name (required)");
    io:println("- Email Address (required)");
    io:println("- Company Name (optional)");
    io:println("- Phone Number (optional)");
    
    io:println("\nStandard Configuration:");
    io:println("- Auto-create contacts for new emails: enabled");
    io:println("- Form theme: default_style");
    io:println("- Submit button: 'Submit'");
    io:println("- Language: English");
    
    io:println("\nNext Steps:");
    io:println("1. Review the audit results above to identify forms that need updating");
    io:println("2. Use this standardized template as the basis for all new lead capture forms");
    io:println("3. Update existing forms to match the standardized field naming convention");
    io:println("4. Ensure consistent styling and validation rules across all campaigns");
}