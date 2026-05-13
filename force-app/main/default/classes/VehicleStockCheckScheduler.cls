public class VehicleStockCheckScheduler implements Schedulable {
    public void execute(SchedulableContext ctx) {
        VehicleStockCheckBatch batch = new VehicleStockCheckBatch();
        Database.executeBatch(batch, 200);
    }
}
