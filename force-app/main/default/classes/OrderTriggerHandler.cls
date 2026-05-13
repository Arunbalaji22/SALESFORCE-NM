public with sharing class OrderTriggerHandler {
    public static void beforeInsert(List<Order__c> newList) {
        assignNearestDealer(newList);
    }
    
    private static void assignNearestDealer(List<Order__c> newList) {
        // Collect customer IDs
        Set<Id> customerIds = new Set<Id>();
        for (Order__c ord : newList) {
            if (ord.Customer__c != null && ord.Dealer__c == null) {
                customerIds.add(ord.Customer__c);
            }
        }
        
        if (customerIds.isEmpty()) return;
        
        // Fetch Customers with their locations
        Map<Id, Customer__c> customers = new Map<Id, Customer__c>(
            [SELECT Id, Location__c FROM Customer__c WHERE Id IN :customerIds AND Location__c != null]
        );
        
        // Fetch all dealers
        List<Dealer__c> dealers = [SELECT Id, Location__c FROM Dealer__c WHERE Location__c != null];
        
        // Simplified assignment logic (in a real scenario, use Geolocation functions)
        // Here we just do a string match or assign the first available for demonstration
        for (Order__c ord : newList) {
            if (ord.Dealer__c == null && customers.containsKey(ord.Customer__c)) {
                String custLoc = customers.get(ord.Customer__c).Location__c;
                for (Dealer__c d : dealers) {
                    if (d.Location__c == custLoc) {
                        ord.Dealer__c = d.Id;
                        break;
                    }
                }
                // Fallback
                if (ord.Dealer__c == null && !dealers.isEmpty()) {
                    ord.Dealer__c = dealers[0].Id;
                }
            }
        }
    }
}
