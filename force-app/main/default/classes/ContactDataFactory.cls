public with sharing class ContactDataFactory {
    public static void processContacts(){
        List<Contact> contacts = [SELECT Id,LeadSource,Title,Account.Description FROM Contact];
        List<Contact> updatedContacts = new List<Contact>();

        for(Contact c: contacts){
            if(c.LeadSource == 'Web'){
                c.Title = 'Web Lead';
                updatedContacts.add(c);
            }

            List<Database.SaveResult> res = Database.update(updatedContacts, false);

            for(Integer i = 0; i < res.size(); i++){
                if(res[i].isSuccess()){
                    Account acc = new Account(Description = updatedContacts[i].Account.Description);
                }
            }

        }
    }
}