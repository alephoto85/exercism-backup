object SpaceAge:
  def onEarth(age: Double): Double = age / 31_557_600

  def onVenus(age: Double): Double = SpaceAge.onEarth(age) / 0.61519726 

  def onMercury(age: Double): Double = SpaceAge.onEarth(age) / 0.2408467

  def onMars(age: Double): Double = SpaceAge.onEarth(age) / 1.8808158

  def onJupiter(age: Double): Double = SpaceAge.onEarth(age) / 11.862615

  def onSaturn(age: Double): Double = SpaceAge.onEarth(age) / 29.447498

  def onUranus(age: Double): Double = SpaceAge.onEarth(age) / 84.016846

  def onNeptune(age: Double): Double = SpaceAge.onEarth(age) / 164.79132

/** 
** Notes alternative implementation with match 
**
** object SpaceAge:
**         def ageOnP(age: Double, planet: String) =
**             val ageOnEarth = age / 31_557_600
**             planet match
**                        case "Earth"   => ageOnEarth
**                        case "Venus"   => ageOnEarth / 0.61519726
**                        case "Mercury" => ageOnEarth / 0.2408467
**                        case "Mars"    => ageOnEarth / 1.8808158
**                        case "Jupiter" => ageOnEarth / 11.862615
**                        case "Saturn"  => ageOnEarth / 29.447498
**                        case "Uranus"  => ageOnEarth / 84.016846
**                        case "Neptune" => ageOnEarth / 164.79132
**         end ageOnP
**
**
** Notes alternative implementation with enum and match 
**
** enum Planet:
**       case Earth, Venus, Mercury, Mars, Jupiter, Saturn, Uranus, Neptune
** object SpaceAge:
**         import Planet.*
**          def ageOnP(age: Double, planet: Planet) =
**              val ageOnEarth = age / 31_557_600
**              planet match
**                       case Earth   => ageOnEarth
**                       case Venus   => ageOnEarth / 0.61519726
**                       case Mercury => ageOnEarth / 0.2408467
**                       case Mars    => ageOnEarth / 1.8808158
**                       case Jupiter => ageOnEarth / 11.862615
**                       case Saturn  => ageOnEarth / 29.447498
**                       case Uranus  => ageOnEarth / 84.016846
**                       case Neptune => ageOnEarth / 164.79132
**         end ageOnP
**/