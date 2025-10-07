@isTest
public class WeatherCallout_Test {
    
    @testSetup
    static void setup() {
        List<NL_Country__c> countries = new List<NL_Country__c>();
        List<NL_Region__c> regions = new List<NL_Region__c>();
        List<NL_City__c> cities = new List<NL_City__c>();
        
        // insert 3 countries
        for (Integer i=0;i<3;i++) {
            countries.add(new NL_Country__c(Name = 'Country ' + i));
        }
        insert countries;
        
        //Insert 03 regions for each country
        for(NL_Country__c country : countries){
            for(Integer i=0;i<3;i++){
                regions.add(new NL_Region__c(Name = 'Region ' + i, NL_Country__c = country.Id));
            }
        }
        insert regions;
        
        //Insert 03 cities for each region
        for(NL_Region__c region : regions){
            for(Integer i=0;i<3;i++){
                cities.add(new NL_City__c(Name = 'City ' + i, NL_Region__c = region.Id));
            }
        }
        insert cities;
        
    }
    
	@isTest static void testWarmTemp() {
        
    }
}