trigger WebinarTrigger on Webinar_Member__c(before insert, before update,after insert,after update,after delete) {
    if(Trigger.isBefore){
        if(Trigger.isInsert || Trigger.isUpdate){
            Webinar_TriggerData.testDuplication();
        }
    }
    
    if(Trigger.isAfter){
        Set<Id> webinarIds = new Set<Id>();

        if(Trigger.isInsert){
            for(Webinar_Member__c m : Trigger.new){
                webinarIds.add(m.Webinar__c);
            }
        }
        if(Trigger.isDelete){
           for(Webinar_Member__c m : Trigger.old){
                webinarIds.add(m.Webinar__c);
            }
        }
            
        List<AggregateResult> memList = [SELECT Webinar__c webinarId,COUNT(Id) memberCount FROM Webinar_Member__c WHERE Webinar__c IN :webinarIds GROUP BY Webinar__c];

        Map<Id,Integer> webinarMap = new Map<Id,Integer>();
        for(AggregateResult ar : memList){
            Id wId = (Id)ar.get('webinarId');
            Integer count = (Integer)ar.get('memberCount');
            webinarMap.put(wId,count);
        }

        List<Webinar__c> webinarList = new List<Webinar__c>();
        for(Id m : webinarIds){
            webinarList.add(new Webinar__c(
                Id = m,
                Number_of_Participants__c = webinarMap.containsKey(m) ? webinarMap.get(m) : 0
            ));
        }

        update webinarList;
        
    }
}