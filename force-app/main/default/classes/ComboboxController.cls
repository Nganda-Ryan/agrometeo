public with sharing class ComboboxController {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [SELECT Name, Id FROM Account ORDER BY Name LIMIT 7];
    }
    
}