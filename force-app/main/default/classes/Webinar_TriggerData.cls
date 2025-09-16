public with sharing class Webinar_TriggerData {
    public static void testDuplication(){

        List<Webinar_Member__c> newMembers = Trigger.new;
        for(Webinar_Member__c m : newMembers){
           List<Webinar_Member__c> foundMembers = [SELECT Id FROM Webinar_Member__c WHERE Contact__c = :m.Contact__c];
 
           if(foundMembers.size() > 0) {
           m.addError('Contact already registered for the webinar!');
           }
        }

    }
}