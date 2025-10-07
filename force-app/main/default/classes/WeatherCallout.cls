public class WeatherCallout {
    private Current current = new Current();
    
    public void exec(){
        Http http = new Http();
        List<NL_City__c> cities = [SELECT Name, NL_Observation_Time__c, NL_Temperature__c, NL_Observation_Date_Time__c, NL_Wind_Direction__c, NL_Weather_Code__c, NL_Weather_Icon__c, NL_Weather_Description__c, NL_Wind_Speed__c, NL_Wind_Degree__c, NL_Pressure__c, NL_Precipitation__c, NL_Humidity__c FROM NL_City__c WHERE NL_Region__r.NL_Country__r.Name = 'Cameroon'];
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');
        List<NL_City__c> upCities = new List<NL_City__c>();
        String middle = '';
        
        for(NL_City__c city : cities){
            try{
                String ep = 'http://api.weatherstack.com/current?access_key=02647e12f3216f098e93eadd8e2cceec&query=' + EncodingUtil.urlEncode(city.Name, 'UTF-8');
                System.debug('URL :: ' + ep);
                
                request.setEndpoint(ep);
                HttpResponse response = http.send(request);
                
                
                
                Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
                middle = JSON.serialize(results.get('current'));
                current = (Current) JSON.deserialize(middle, Current.class);
                
                
                String obTime = (String) current.observation_time;
                obTime = obTime.replace(' AM', '');
                obTime = obTime.replace(' PM', '');
                String[] splitTime = obTime.split(':');
                Time timeChange = Time.newInstance( Integer.valueOf(splitTime[0]), Integer.valueOf(splitTime[1]), 0, 0);
                
                city.NL_Observation_Time__c = timeChange;
                city.NL_Observation_Date_Time__c = System.now();
                city.NL_Temperature__c = (Integer) current.temperature;
                
                city.NL_Weather_Code__c = (Integer) current.weather_code;
                
                city.NL_Weather_Icon__c = (String) current.weather_icons[0];
                
                city.NL_Weather_Description__c = (String) current.weather_descriptions[0];
                
                city.NL_Wind_Speed__c = (Integer) current.wind_speed;
                
                city.NL_Wind_Degree__c = (Integer) current.wind_degree;
                
                city.NL_Precipitation__c = (Decimal) current.precip;
                
                city.NL_Humidity__c = (Integer) current.humidity;
                
                
				upCities.add(city);
            }catch(Exception e){
                
                System.debug('ERROR :: ' + e);
            }
        }
        update upCities;
        System.debug(' Datas succesfully retrieve' + upCities);
        
        for(NL_City__c city : upCities){
            system.debug('NEW CITY :: ' + city.Name);
        }
    }
    
    public NL_City__c getNewValues(String name){
        System.debug('Start of callout');
		Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');
        List<NL_City__c> upCities = new List<NL_City__c>();
        NL_City__c city = new NL_City__c();
        String tmp = '';
        
		try{
            String ep = 'http://api.weatherstack.com/current?access_key=ca16a82f8ab1671c5417354062db4cbf&query=' + EncodingUtil.urlEncode(name, 'UTF-8');
            request.setEndpoint(ep);
            HttpResponse response = http.send(request);
            
            Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            tmp = JSON.serialize(results.get('current'));
            current = (Current) JSON.deserialize(tmp, Current.class);
            
            //observation_time
            String obTime = (String) current.observation_time;
            obTime = obTime.replace(' AM', '');
            obTime = obTime.replace(' PM', '');
            String[] splitTime = obTime.split(':');
            Time timeChange = Time.newInstance( Integer.valueOf(splitTime[0]), Integer.valueOf(splitTime[1]), 0, 0);
            city.NL_Observation_Time__c = timeChange;
            
            city.NL_Observation_Date_Time__c = System.now();
            
            city.NL_Temperature__c = (Integer) current.temperature;
            
            city.NL_Weather_Code__c = (Integer) current.weather_code;
            
            city.NL_Weather_Icon__c = (String) current.weather_icons[0];
            
            city.NL_Weather_Description__c = (String) current.weather_descriptions[0];
            
            city.NL_Wind_Speed__c = (Integer) current.wind_speed;
            
            city.NL_Pressure__c = (Decimal) current.pressure;
            
            city.NL_Wind_Degree__c = (Integer) current.wind_degree;
            
            city.NL_Precipitation__c = (Decimal) current.precip;
            
            city.NL_Humidity__c = (Integer) current.humidity;
        }
        catch(Exception e){
            System.debug('ERROR :: ' + e);
        }
        System.debug('city ' + city);
        System.debug('End of callout');
        return city;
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
        public Decimal precip;
        public Integer humidity;
        public Integer cloudcover;
        public Integer feelslike;
        public Integer uv_index;
        public Integer visibility;
        public String is_day;
    }
}