module LeapYear (isLeapYear) where

isLeapYear :: Integer -> Bool
isLeapYear year = x || (y && z)
  where
    x = if year `mod` 400 == 0 then True else False
    y = if year `mod` 100 == 0 then False else True
    z = if year `mod` 4 == 0   then True else False
 
  
  
  {- 
    | year `mod` 400 == 0 = True
    | year `mod` 100 == 0 = False
    | year `mod` 4   == 0 = True
    | otherwise           = False
  -}
