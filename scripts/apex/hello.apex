// Use .apex files to store anonymous Apex.
// You can execute anonymous Apex in VS Code by selecting the
//     apex text and running the command:
//     SFDX: Execute Anonymous Apex with Currently Selected Text
// You can also execute the entire file by running the command:
//     SFDX: Execute Anonymous Apex with Editor Contents

string tempvar = 'Enter_your_name_here';
System.debug('Hello World!');
System.debug('My name is ' + tempvar);


/*Given the Contact object has a custom checkbox field Outdated__c with default value false
When the Apex method processes all Contact records in the org
Then any Contact whose LeadSource value is no longer active in the picklist is marked as Outdated__c = true
And Contacts whose LeadSource is active remain unchanged
And the changes are applied to the corresponding Contact records*/
deactivateAccounts(SObject target, SObject source){
    Account a = new Account(name = 'New Account');
   
    for(String s : a.getPopulatedFieldsAsMap().keySet()){
        Object targetField = target.get(target);
    }
}