@isTest
global class WeatherHttpCalloutMock_Test implements HttpCalloutMock {
	// Implement this interface method
    global HTTPResponse respond(HTTPRequest request) {
        // Create a fake response
        HttpResponse response = new HttpResponse();
        String hour = String.valueOf(System.now().hour() - 1);
        hour = hour + ':' + String.valueOf(System.now().minute());
        response.setHeader('Content-Type', 'application/json');
        String body = '{"request":{"type":"City","query":"City 1, United States of America","language":"en","unit":"m"},"location":{"name":"City 1","country":"United States of America","region":"City 1","lat":"40.714","lon":"-74.006","timezone_id":"America/New_York","localtime":"2022-08-18 05:44","localtime_epoch":1660801440,"utc_offset":"-4.0"},"current":{"observation_time":"' + hour +' AM","temperature":21,"weather_code":116,"weather_icons":["https://assets.weatherstack.com/images/wsymbols01_png_64/wsymbol_0004_black_low_cloud.png"],"weather_descriptions":["Partly cloudy"],"wind_speed":17,"wind_degree":270,"wind_dir":"W","pressure":1013,"precip":0,"humidity":59,"cloudcover":25,"feelslike":21,"uv_index":1,"visibility":16,"is_day":"no"}}';
        response.setBody(body);
        response.setStatusCode(200);
        return response;
    }
}