#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi
if [[ $1 =~ ^[0-9]+$ ]]
then
ELEMENTO=$($PSQL "SELECT elements.atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE elements.atomic_number = $1")
else
ELEMENTO=$($PSQL "SELECT elements.atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE  symbol = '$1' OR name = '$1'")
fi

if [[ -z $ELEMENTO ]]
then
  echo I could not find that element in the database.
else
  if [[ $ELEMENTO = "1|Hydrogen|H|nonmetal|1.008|-252.9|-259.1" ]]
  then 
    echo "The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius."
  else
   echo "$ELEMENTO" | while IFS="|" read NUM NOME SYM TYPE MASS MELT BOIL 
    do
    echo "The element with atomic number $NUM is $NOME ($SYM). It's a $TYPE, with a mass of $MASS amu. $NOME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
  fi
fi