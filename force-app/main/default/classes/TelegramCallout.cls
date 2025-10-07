public class TelegramCallout {
    @AuraEnabled
    public static string exec(String chat_id, String message){
        String endpoint = 'https://api.telegram.org/bot5649182573:AAFIl5nmI3i8L7y5qwnS-wBVN7EQvmvOBGU/sendMessage?chat_id=' + chat_id +'&text=' + message;
        //1248621339
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setMethod('GET');


        try {
            request.setEndpoint(endpoint);
            HttpResponse response = http.send(request);
            System.debug(response);
            //Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());

            //System.debug(results);

            return null;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}