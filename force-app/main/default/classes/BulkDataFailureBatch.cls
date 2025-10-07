global class BulkDataFailureBatch implements Database.Batchable<SObject> {

    // 1. Méthode start : Définir les données à traiter
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([SELECT Name, Email FROM Lead WHERE IsConverted = FALSE LIMIT 10]);
    }

    // 2. Méthode execute : Traiter chaque lot d'enregistrements
    global void execute(Database.BatchableContext bc, List<Lead> scope) {
        // Simuler une erreur pour tout le lot
        throw new DmlException('Erreur simulée pour tout le batch');
    }

    // 3. Méthode finish : Nettoyage après l'exécution
    global void finish(Database.BatchableContext bc) {
        System.debug('Le job a échoué volontairement.');
    }
}