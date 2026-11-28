class Badge {
    public String print(Integer id, String name, String department) {
        // New variable for better reading
        
        String newId = id != null ? "[" + id.toString() + "] - " : "" ;
        String newDep = department != null ? department.toUpperCase() : "OWNER";
      return  newId + name + " - " + newDep;
        
     }
}
