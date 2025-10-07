public class RPU_DailyBulkJobScheduler {
	@InvocableMethod(callout=true label='Check Bulk Jobs' description='Check Bulk jobs for failures and send alerts.')
    public static List<Boolean> checkJobs() {
        Boolean isError = false;

        try {
            String token = userInfo.getSessionId();
            if (token == null) {
                System.debug('Failed to retrieve bearer token.');
                isError = true;
            } else {
                String[] jobEndpoints = new String[] {
                    '/services/data/v57.0/jobs/ingest', // Bulk Ingest (Classic, V2Ingest, BigObjectIngest)
                    '/services/data/v57.0/jobs/query'  // Bulk Query
                };

                for (String endpoint : jobEndpoints) {
                    if (checkBulkJobs(endpoint, token)) {
                        isError = false;
                        break;
                    }
                }

                System.debug('No failed jobs found.');
            }
        } catch (Exception e) {
            System.debug('Exception in checkJobs: ' + e.getMessage());
            isError = true;
        }

        return new List<Boolean> { isError };
    }

    private static Boolean checkBulkJobs(String endpoint, String token) {
        try {
            Datetime last24Hours = Datetime.now().addDays(-1);

            while (endpoint != null) {
                HttpRequest req = new HttpRequest();
                req.setEndpoint(URL.getOrgDomainUrl().toExternalForm() + endpoint);
                req.setMethod('GET');
                req.setHeader('Authorization', 'Bearer ' + token);
                req.setHeader('Content-Type', 'application/json');

                Http http = new Http();
                HttpResponse res = http.send(req);

                if (res.getStatusCode() == 200) {
                    Map<String, Object> response = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
                    List<Object> jobs = (List<Object>) response.get('records');

                    for (Object job : jobs) {
                        Map<String, Object> jobData = (Map<String, Object>) job;

                        if ('Failed'.equals(jobData.get('state')) && Datetime.valueOf((String) jobData.get('createdDate')).getTime() >= last24Hours.getTime()) {
                            System.debug('Failed job found: ' + jobData.get('id'));
                            return true;
                        }
                    }

                    endpoint = (String) response.get('nextRecordsUrl');
                } else {
                    System.debug('Error fetching jobs: ' + res.getBody());
                    return false;
                }
            }
        } catch (Exception e) {
            System.debug('Exception while checking jobs: ' + e.getMessage());
            return false;
        }

        return false;
    }
}