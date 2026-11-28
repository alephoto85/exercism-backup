public class LogLevels {
    
    public static String message(String logLine) {
        // throw new UnsupportedOperationException("Please implement the (static) LogLevels.message() method");
        String[] arr = logLine.split("[:]");
        return  arr[1].trim();
    }

    public static String logLevel(String logLine) {
        // throw new UnsupportedOperationException("Please implement the (static) LogLevels.logLevel() method");
         String[] arr = logLine.split("[:\\[\\]]");
         return arr[1].toLowerCase().trim();
    }

    public static String reformat(String logLine) {
        //throw new UnsupportedOperationException("Please implement the (static) LogLevels.reformat() method");
        // return String.format("%s (%s)", message(logLine), logLevel(logLine));
        return message(logLine) + " " + "(" + logLevel(logLine) + ")";
          
    }
}
