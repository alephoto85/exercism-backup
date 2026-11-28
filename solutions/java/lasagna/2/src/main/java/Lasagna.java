public class Lasagna {
    public int expectedMinutesInOven(){
        int minutes = 40;
        return minutes;
    }

    public int remainingMinutesInOven(int actualMinutes){
        return this.expectedMinutesInOven() - actualMinutes;
    }

    public int preparationTimeInMinutes(int layers){
        return layers * 2;
    }

    public int totalTimeInMinutes(int layers, int actualMinutes){
        return this.preparationTimeInMinutes(layers) + actualMinutes;
    }
}
