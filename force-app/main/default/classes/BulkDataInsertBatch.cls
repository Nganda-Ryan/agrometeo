global class BulkDataInsertBatch implements Database.Batchable<SObject> {
	// Query to fetch data to process
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([SELECT Name, Email FROM Lead WHERE IsConverted = FALSE]);
    }

    // Process records in batches
    global void execute(Database.BatchableContext bc, List<Lead> scope) {
        // Update the Lead records in bulk
        for (Lead l : scope) {
            l.Status = 'Working - Contacted';
        }
        // Perform bulk DML
        Database.update(scope, false); // 'false' means partial success allowed
    }

    // Finalize after batch processing
    global void finish(Database.BatchableContext bc) {
        System.debug('Batch processing completed');
    }
}