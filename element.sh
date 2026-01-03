#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ ! $1 ]]
then
  echo Please provide an element as an argument.
fi

if [[ "$1" =~ ^[0-9]+$ ]]
then
  NUM_Q_RESULT=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE atomic_number=$1")
  if [[ -z $NUM_Q_RESULT ]]
  then
    echo I could not find that element in the database.
  else
    echo $NUM_Q_RESULT | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE WEIGHT MELTING BOILING
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $WEIGHT amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius." 
    done
  fi
fi

shopt -s nocasematch

if [[ "$1" =~ ^[a-z]{1,2}$ ]]
then
  NUM_Q_RESULT=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE symbol='$1'")
  if [[ -z $NUM_Q_RESULT ]]
  then
    echo I could not find that element in the database.
  else
    echo $NUM_Q_RESULT | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE WEIGHT MELTING BOILING
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $WEIGHT amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius." 
    done
  fi
fi

if [[ "$1" =~ ^[a-z]{3,}$ ]]
then
  NUM_Q_RESULT=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE name='$1'")
  if [[ -z $NUM_Q_RESULT ]]
  then
    echo I could not find that element in the database.
  else
    echo $NUM_Q_RESULT | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL TYPE WEIGHT MELTING BOILING
    do
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $WEIGHT amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius." 
    done
  fi
fi