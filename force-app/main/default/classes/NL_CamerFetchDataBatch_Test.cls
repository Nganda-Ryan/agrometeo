@isTest
public class NL_CamerFetchDataBatch_Test {
	@testSetup
    static void setup(){
        List<NL_Country__c> countries = new List<NL_Country__c>();
        List<NL_Region__c> regions = new List<NL_Region__c>();
        List<NL_City__c> cities = new List<NL_City__c>();
        
        countries.add(new NL_Country__c(Name = 'Cameroon'));
        countries.add(new NL_Country__c(Name = 'Nigeria'));
        insert countries;
       
        //Insert 03 regions for each country
        regions.add(new NL_Region__c(Name = 'Center', NL_Country__c = countries[0].Id));
        regions.add(new NL_Region__c(Name = 'Littoral', NL_Country__c = countries[0].Id));
        insert regions;
        
        //Insert 03 cities for each region
        cities.add(new NL_City__c(Name = 'Yaounde', NL_Region__c = regions[0].Id, NL_Observation_Date_Time__c = System.now()));
        cities.add(new NL_City__c(Name = 'Bafia ', NL_Region__c = regions[0].Id, NL_Observation_Date_Time__c = System.now()));
        insert cities;
    }
    
    
    @isTest
    static void calloutTest(){
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new BatchHttpCalloutMock_Test());
        List<NL_City__c> cities = [SELECT Name, NL_Observation_Time__c, NL_Temperature__c, NL_Weather_Code__c, NL_Weather_Icon__c, NL_Weather_Description__c, NL_Wind_Speed__c, NL_Wind_Degree__c, NL_Pressure__c, NL_Precipitation__c, NL_Observation_Date_Time__c, NL_Wind_Direction__c, NL_Humidity__c FROM NL_City__c WHERE NL_Region__r.NL_Country__r.Name = 'Cameroon'];
        NL_CamerFetchDataBatch ncb = new NL_CamerFetchDataBatch();
        Id batchId = Database.executeBatch(ncb);
        Test.stopTest();

        List<NL_City__c> updatedCities = [SELECT Name, NL_Observation_Time__c, NL_Temperature__c, NL_Weather_Code__c, NL_Weather_Icon__c, NL_Weather_Description__c, NL_Wind_Speed__c, NL_Wind_Degree__c, NL_Pressure__c, NL_Precipitation__c, NL_Observation_Date_Time__c, NL_Wind_Direction__c, NL_Humidity__c FROM NL_City__c WHERE NL_Region__r.NL_Country__r.Name = 'Cameroon'];
        System.debug(updatedCities[0]);
        System.assertNotEquals(cities[0].NL_Weather_Code__c, updatedCities[0].NL_Weather_Code__c);
        
    }
}