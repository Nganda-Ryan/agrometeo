global class NL_CamerFetchDataBatch implements Database.Batchable<sObject>, Database.AllowsCallouts {
    public static Integer recordsProcessed = 0;
    global String query = 'SELECT Name, NL_Observation_Time__c, NL_Temperature__c, NL_Weather_Code__c, NL_Weather_Icon__c, NL_Weather_Description__c, NL_Wind_Speed__c, NL_Wind_Degree__c, NL_Pressure__c, NL_Precipitation__c, NL_Observation_Date_Time__c, NL_Wind_Direction__c, NL_Humidity__c FROM NL_City__c WHERE NL_Region__r.NL_Country__r.Name = \'Cameroon\' LIMIT 1';
               
     
    global Database.QueryLocator start(Database.BatchableContext BC) {
       System.debug('Start');
       return Database.getQueryLocator(query);
    }

    global static void execute(Database.BatchableContext BC, List<NL_City__c> cities) {
        Http http = new Http();
        HttpRequest request;
        String middle = '';
        
        
        System.debug('Execute');
        Current current = new Current();
        CalloutResponse results = new CalloutResponse();
        List<NL_City__c> upCities = new List<NL_City__c>();
        
        for(NL_City__c city : cities){
			 
            try {
                recordsProcessed = recordsProcessed + 1;
                
                request = new HttpRequest();
                request.setMethod('GET');
                String ep = 'callout:weatherstack/current?access_key=ca16a82f8ab1671c5417354062db4cbf&query=' + EncodingUtil.urlEncode(city.Name, 'UTF-8');
                System.debug(ep);
                request.setEndpoint(ep);
                HttpResponse response = http.send(request);
                
                results = (CalloutResponse) JSON.deserializeStrict(response.getBody(), CalloutResponse.class);
                /*
                System.debug('RESULTS Request :: ' + results.request.type);
                System.debug('RESULTS Location :: ' + results.location.Name);
                System.debug('RESULTS Current :: ' + results.current.observation_time);
				*/
                
                //Observation time
                String obTime = (String) results.current.observation_time;
                obTime = obTime.replace(' AM', '');
                obTime = obTime.replace(' PM', '');
                String[] splitTime = obTime.split(':');
                Time timeChange = Time.newInstance( Integer.valueOf(splitTime[0]), Integer.valueOf(splitTime[1]), 0, 0);
                //Observation dateTime
                
                city.NL_Observation_Time__c = timeChange;
                
                city.NL_Temperature__c = (Integer) results.current.temperature;
                
                city.NL_Weather_Code__c = (Integer) results.current.weather_code;
                
                city.NL_Weather_Icon__c = (String) results.current.weather_icons[0];
                
                city.NL_Weather_Description__c = (String) results.current.weather_descriptions[0];
                
                city.NL_Wind_Speed__c = (Integer) results.current.wind_speed;
                
                city.NL_Wind_Degree__c = (Integer) results.current.wind_degree;
                
                city.NL_Precipitation__c = (Decimal) results.current.precip;
                
                city.NL_Pressure__c = (Decimal) results.current.pressure;
                
                city.NL_Wind_Direction__c = (String) results.current.wind_dir;
                
                city.NL_Observation_Date_Time__c = System.now();
                
                city.NL_Humidity__c = (Integer) results.current.humidity;
                
                
				upCities.add(city);
                recordsProcessed = recordsProcessed + 1;
             }
             catch (Exception e) {         
               System.debug('Error:' + e.getMessage() + 'Line no:' + e.getLineNumber() );           
             }
          }
        update upCities;
   }   
    
   global void finish(Database.BatchableContext BC){
       System.debug(recordsProcessed + ' records processed. Shazam !');
       /*
        AsyncApexJob job = [SELECT Id, Status, NumberOfErrors,
            JobItemsProcessed,
            TotalJobItems, CreatedBy.Email
            FROM AsyncApexJob
            WHERE Id = :bc.getJobId()];
		*/
   }
   

    public class CalloutResponse {
        public Request request = new Request();
        public Location location = new Location();
        public Current current = new Current();
    }
	
    public class Request {     
        public String type;
        public String query;
        public String language;
        public String unit;
    }
    public class Location {
        public String name;
        public String country;
        public String region;
        public Decimal lat;
        public Decimal lon;
        public String timezone_id;
        public String localtime; //'2022-08-12 04:30'
        public Integer localtime_epoch;
        public Decimal utc_offset;
    }
    public class Current {
        public String observation_time;
        public Integer temperature;
        public Integer weather_code;
        public List<String> weather_icons;
        public List<String> weather_descriptions;
        public Integer wind_speed;
        public Integer wind_degree;
        public String wind_dir;
        public Integer pressure;
        public Datetime localtime;
        public Decimal precip;
        public Integer humidity;
        public Integer cloudcover;
        public Integer feelslike;
        public Integer uv_index;
        public Integer visibility;
        public String is_day;
    }
}