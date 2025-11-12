public with sharing class SB_EnterReceipts_ctr {

    @AuraEnabled
    public static List<SObject> getAssets(String recordId){
        try {
            return [SELECT Id, Name FROM Asset WHERE AccountId = :recordId AND Status <> 'Obsolete'];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}