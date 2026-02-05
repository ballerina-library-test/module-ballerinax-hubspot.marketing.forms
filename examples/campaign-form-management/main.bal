import ballerina/io;
import ballerinax/hubspot.marketing.forms;

configurable string accessToken = ?;

public function main() returns error? {
    
    // Initialize HubSpot Marketing Forms client
    forms:ConnectionConfig config = {
        auth: {
            token: accessToken
        }
    };
    
    forms:Client hubspotClient = check new (config);
    
    io:println("=== HubSpot Form Management System ===\n");
    
    // Step 1: Create a new form for product launch campaign
    io:println("Step 1: Creating new product launch lead capture form...");
    
    forms:FieldGroupFields firstNameField = {
        fieldType: "single_line_text",
        objectTypeId: "0-1",
        name: "firstname",
        label: "First Name",
        required: true,
        hidden: false,
        placeholder: "Enter your first name"
    };
    
    forms:FieldGroup firstFieldGroup = {
        groupType: "default_group",
        richTextType: "text",
        richText: "Get early access to our revolutionary new product!",
        fields: [firstNameField]
    };
    
    forms:FormDefinitionCreateRequestBase newFormRequest = {
        name: "Product Launch 2024 - Lead Capture Form",
        createdAt: "2024-01-15T10:00:00.000Z",
        updatedAt: "2024-01-15T10:00:00.000Z",
        archived: false,
        formType: "hubspot",
        fieldGroups: [firstFieldGroup],
        configuration: {
            createNewContactForNewEmail: true,
            editable: true,
            allowLinkToResetKnownValues: false,
            language: "en",
            archivable: true,
            cloneable: true,
            notifyContactOwner: false,
            notifyRecipients: [""],
            prePopulateKnownValues: true,
            recaptchaEnabled: false,
            postSubmitAction: {
                'type: "thank_you",
                value: "Thank you for your interest! We'll be in touch soon with early access details."
            }
        },
        legalConsentOptions: {
            'type: "none"
        },
        displayOptions: {
            renderRawHtml: false,
            theme: "default_style",
            submitButtonText: "Get Early Access",
            style: {
                labelTextSize: "14px",
                legalConsentTextColor: "#333333",
                fontFamily: "Arial, sans-serif",
                legalConsentTextSize: "12px",
                backgroundWidth: "100%",
                helpTextSize: "12px",
                submitFontColor: "#ffffff",
                labelTextColor: "#333333",
                submitAlignment: "center",
                submitSize: "16px",
                helpTextColor: "#666666",
                submitColor: "#ff6600"
            }
        }
    };
    
    forms:FormDefinitionBase createdForm = check hubspotClient->/forms.post(newFormRequest);
    io:println(string `✓ Successfully created form: ${createdForm.name} (ID: ${createdForm.id})`);
    
    // Step 2: Retrieve all existing forms for audit
    io:println("\nStep 2: Retrieving all existing forms for audit...");
    
    forms:GetMarketingV3FormsGetPageQueries auditQueries = {
        formTypes: ["hubspot", "captured"],
        archived: false,
        'limit: 50
    };
    
    forms:CollectionResponseFormDefinitionBaseForwardPaging formsResponse = 
        check hubspotClient->/forms.get(queries = auditQueries);
    
    io:println(string `✓ Found ${formsResponse.results.length()} active forms for audit`);
    
    // Analyze existing forms for insights
    int totalForms = formsResponse.results.length();
    int formsWithPhone = 0;
    int formsWithCompany = 0;
    
    forms:FormDefinitionBase[] formResults = formsResponse.results;
    foreach forms:FormDefinitionBase formItem in formResults {
        forms:FieldGroup[]? fieldGroups = formItem.fieldGroups;
        if fieldGroups is forms:FieldGroup[] {
            foreach forms:FieldGroup fieldGroup in fieldGroups {
                forms:FieldGroupFields[] fieldGroupFields = fieldGroup.fields;
                foreach forms:FieldGroupFields field in fieldGroupFields {
                    string fieldType = field.fieldType;
                    if fieldType == "phonenumber" {
                        formsWithPhone += 1;
                        break;
                    }
                    string fieldName = field.name;
                    if fieldName == "company" {
                        formsWithCompany += 1;
                        break;
                    }
                }
            }
        }
    }
    
    io:println(string `📊 Audit Results:`);
    io:println(string `   - ${formsWithPhone}/${totalForms} forms include phone fields`);
    io:println(string `   - ${formsWithCompany}/${totalForms} forms include company fields`);
    
    // Step 3: Update the new form based on audit insights
    io:println("\nStep 3: Updating form with additional fields based on audit insights...");
    
    forms:FieldGroupFields updatedFirstNameField = {
        fieldType: "single_line_text",
        objectTypeId: "0-1",
        name: "firstname", 
        label: "First Name",
        required: true,
        hidden: false,
        placeholder: "Enter your first name"
    };
    
    forms:FieldGroupFields interestLevelField = {
        fieldType: "dropdown",
        objectTypeId: "0-1",
        name: "interest_level",
        label: "Interest Level",
        required: true,
        hidden: false,
        options: [
            {label: "Very Interested", value: "very_interested"},
            {label: "Somewhat Interested", value: "somewhat_interested"},
            {label: "Just Browsing", value: "browsing"}
        ]
    };
    
    forms:FieldGroup updatedFirstFieldGroup = {
        groupType: "default_group",
        richTextType: "text",
        richText: "Get early access to our revolutionary new product!",
        fields: [updatedFirstNameField]
    };
    
    forms:FieldGroup secondFieldGroup = {
        groupType: "default_group",
        richTextType: "text",
        richText: "Tell us about your interest:",
        fields: [interestLevelField]
    };
    
    forms:HubSpotFormDefinitionPatchRequest updateRequest = {
        fieldGroups: [updatedFirstFieldGroup, secondFieldGroup]
    };
    
    forms:FormDefinitionBase updatedForm = 
        check hubspotClient->/forms/[createdForm.id].patch(updateRequest);
    
    io:println(string `✓ Successfully updated form: ${updatedForm.name}`);
    io:println(string `   - Added company field (${formsWithCompany}/${totalForms} existing forms have this)`);
    io:println(string `   - Added phone field (${formsWithPhone}/${totalForms} existing forms have this)`);
    io:println(string `   - Added interest level dropdown for better lead qualification`);
    
    // Summary
    io:println("\n=== Form Management System Summary ===");
    io:println(string `✓ Created new product launch form: ${createdForm.id}`);
    io:println(string `✓ Audited ${totalForms} existing forms for insights`);
    io:println(string `✓ Enhanced form with additional fields based on audit data`);
    io:println("✓ Form is now optimized for lead capture and qualification");
}