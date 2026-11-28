public class CarsAssemble {
    final double CARS_PROD = 221;
    
    public double productionRatePerHour(int speed){
        double cars_per_hour = 0;
        
        if(speed >= 1 && speed <= 4) {
             cars_per_hour = speed * CARS_PROD;
        } else if(speed >= 5 && speed <= 8) {
            cars_per_hour = (speed * CARS_PROD) * 0.90;
        } else if (speed == 9) {
            cars_per_hour = (speed * CARS_PROD) * 0.80;
        } else {
            cars_per_hour = (speed * CARS_PROD) * 0.77;
        }
        
    return cars_per_hour;
    }

    public int workingItemsPerMinute(int speed) {
        return (int) this.productionRatePerHour(speed) / 60;
    }
}
