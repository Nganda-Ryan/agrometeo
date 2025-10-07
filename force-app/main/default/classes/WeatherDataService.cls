public with sharing class WeatherDataService {

    @AuraEnabled(cacheable=true)
    public static List<NL_Country__c> getCountries() {
        return [SELECT Name, Id FROM NL_Country__c ORDER BY Name];
    }
    
    @AuraEnabled(cacheable=true)
    public static List<NL_Region__c> getRegions(Id countryId) {
        return [SELECT Name, Id 
        FROM NL_Region__c 
        WHERE NL_Region__c.NL_Country__r.Id =:countryId
        ORDER BY Name];
    }

    @AuraEnabled(cacheable=true)
    public static List<NL_City__c> getCities(Id regionId) {
        return [SELECT Name 
        FROM NL_City__c
        WHERE NL_City__c.NL_Region__r.Id =:regionId
        ORDER BY Name];
    }

    @AuraEnabled
    public static String getCity(Id cityId) {
        //NL setting NL_Delay value
        Map<String, NL_Settings__c> mcs = NL_Settings__c.getAll();
        NL_Settings__c nlset = mcs.get('min_maj');
        
        Integer delay = (Integer) nlset.NL_Delay__c;
        //Displayed city
        List<NL_City__c> cities = [SELECT Name, NL_Observation_Time__c, NL_Observation_Date_Time__c, NL_Temperature__c, NL_Weather_Icon__c, NL_Wind_Speed__c, NL_Pressure__c, NL_Precipitation__c FROM NL_City__c WHERE Id =:cityId];
        NL_City__c city = cities[0];
        
        DateTime objDt = city.NL_Observation_Date_Time__c;
        DateTime now = System.now();
        Integer i = 0;
        if(now.addMinutes(-delay) >= objDt || cities[0].NL_Observation_Date_Time__c == null){
            //callcout
            WeatherCallout callout = new WeatherCallout();
            NL_City__c result = callout.getNewValues(city.Name);
            result.Name = city.Name;
            result.Id = cities[0].Id;
            System.debug('CALLOUT ' + JSON.serialize(result));
            update result;
            return JSON.serialize(result);
        }
        System.debug('NORMAL ' + city);
        return JSON.serialize(city);
    }
    
    public void call(Id cityId){
        
    }
    
}