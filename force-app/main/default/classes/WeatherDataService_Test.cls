@isTest
public class WeatherDataService_Test {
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
                cities.add(new NL_City__c(Name = 'City ' + i, NL_Region__c = region.Id, NL_Observation_Date_Time__c = System.now()));
            }
        }
        insert cities;
        
        
        //Insert particular city
        string year = String.valueOf(System.now().year());
        string month = String.valueOf(System.now().month());
        string day = String.valueOf(System.now().day());
        string hour = String.valueOf(System.now().hour() - 1);
        string minute = '20';
        string second = '20';
        string stringDate = year + '-' + month + '-' + day + ' ' + hour + ':' + minute +  ':' + second;
        insert new NL_City__c(Name = 'CityX', NL_Region__c = regions[0].Id, NL_Observation_Date_Time__c = Datetime.valueOf(stringDate));
        
        insert new NL_Settings__c(Name = 'min_maj', NL_Delay__c = 5);
        
    }
    
	@isTest static void getCountriesTest() {
        List<NL_Country__c> countries = [SELECT Name, Id FROM NL_Country__c ORDER BY Name];
        List<NL_Country__c> serviceCountries = WeatherDataService.getCountries();
        
        System.assertEquals(countries, serviceCountries);
    }
    
    @isTest static void getRegionsTest(){
        List<NL_Country__c> countries = [SELECT Name, Id FROM NL_Country__c LIMIT 1];
        List<NL_Region__c> regions = [SELECT Name, Id FROM NL_Region__c WHERE NL_Region__c.NL_Country__r.Id=:countries[0].Id];
        List<NL_Region__c> serviceRegions = WeatherDataService.getRegions(countries[0].Id);
        
        System.debug(regions);
        System.debug(serviceRegions);
        System.assertEquals(regions, serviceRegions);
    }
    
	@isTest static void getCitiesTest(){
        List<NL_Region__c> regions = [SELECT Id, Name FROM NL_Region__c LIMIT 1];
        List<NL_City__c> cities = [SELECT Id, Name FROM NL_City__c WHERE NL_City__c.NL_Region__r.Id=:regions[0].Id];
        List<NL_City__c> serviceCities = WeatherDataService.getCities(regions[0].Id);

		System.assertEquals(cities, serviceCities);
    }
    
    @isTest static void getCityTest() {
        List<NL_City__c> cities = [SELECT Id, Name, NL_Observation_Date_Time__c FROM NL_City__c WHERE (NL_Region__r.Name = 'Region 0') AND (Name = 'City 1') LIMIT 2];
        Test.setMock(HttpCalloutMock.class, new WeatherHttpCalloutMock_Test());
        String response = WeatherDataService.getCity(cities[0].Id);
        NL_City__c repObj = (NL_City__c) JSON.deserialize(response, NL_City__c.class);
        System.assertEquals(cities[0].Id, repObj.Id);
    }
    
    @isTest static void getCityTest2() {
        List<NL_City__c> cities = [SELECT Id, Name, NL_Observation_Date_Time__c FROM NL_City__c WHERE (NL_Region__r.Name = 'Region 0') AND (Name = 'CityX') LIMIT 2];
        Test.setMock(HttpCalloutMock.class, new WeatherHttpCalloutMock_Test2());
        String response = WeatherDataService.getCity(cities[0].Id);
        NL_City__c repObj = (NL_City__c) JSON.deserialize(response, NL_City__c.class);
        
        System.debug('BD ' + cities);
        System.debug('RES ' + repObj);
        
        System.assertEquals(cities[0].Id, repObj.Id);
    }
    
}