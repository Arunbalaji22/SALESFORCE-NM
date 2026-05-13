public class VehicleStockCheckBatch implements Database.Batchable<sObject> {
    public Database.QueryLocator start(Database.BatchableContext BC) {
        return Database.getQueryLocator('SELECT Id, Name, Stock__c FROM Vehicle__c WHERE Stock__c <= 5');
    }

    public void execute(Database.BatchableContext BC, List<Vehicle__c> scope) {
        // Logic to send alerts for low stock
        System.debug('Found ' + scope.size() + ' vehicles with low stock.');
        // Implement Email sending logic here
    }

    public void finish(Database.BatchableContext BC) {
        System.debug('VehicleStockCheckBatch finished.');
    }
}
