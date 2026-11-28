public class JedliksToyCar {
    private int distance = 0;
    private int batteryPerc = 100;
    
    public static JedliksToyCar buy() {
         return new JedliksToyCar();
    }

    public String distanceDisplay() {
        return "Driven " + Integer.toString(distance) + " meters";
    }

    public String batteryDisplay() {
        if(batteryPerc == 0){
            return "Battery empty";
        } else {
        return "Battery at " + Integer.toString(batteryPerc) + "%";
        }
    }

    public void drive() {
        if(this.batteryPerc != 0){
            this.distance += 20;
            this.batteryPerc--;
        } 
    }
}
