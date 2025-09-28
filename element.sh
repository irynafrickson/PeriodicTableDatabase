#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -A -t --no-align -c"
# accept first argument as provided element
PROVIDED_ELEMENT=$1
# if there is an argument
if [[ $PROVIDED_ELEMENT ]]
then
  # if input is a number
  if [[ $PROVIDED_ELEMENT =~ ^[0-9]+$ ]]
  then
    # get element info using atomic number
    ELEMENT_INFO=$($PSQL "SELECT atomic_number, symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE atomic_number = $PROVIDED_ELEMENT")
  else
    # get element info using symbol or name
    ELEMENT_INFO=$($PSQL "SELECT atomic_number, symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE symbol = '$PROVIDED_ELEMENT' OR name = '$PROVIDED_ELEMENT'")
  fi
  # if no element in database
  if [[ -z $ELEMENT_INFO ]]
  then
    echo "I could not find that element in the database."
  else  
    # print element info
    echo "$ELEMENT_INFO" | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT;
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    done
  fi
else
  # ask for an argument
  echo -e "Please provide an element as an argument."
fi