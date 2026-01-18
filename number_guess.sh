#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t -A -F"," -c "


echo -e "\nEnter your username:\n"
read USERNAME

# check if username exists
USERNAME_QUERY=$($PSQL "SELECT username FROM users WHERE username='$USERNAME'")
if [[ -z $USERNAME_QUERY ]]
then
  INSERT_USERNAME_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  if [[ $INSERT_USERNAME_RESULT == "INSERT 0 1" ]]
  then
    echo -e "Welcome, $USERNAME! It looks like this is your first time here.\n"
  fi 
else
  #USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
  echo "$($PSQL "SELECT games_played, best_game FROM users WHERE username = '$USERNAME'")" |  while IFS="," read -r GAMES_PLAYED BEST_GAME
  do
    echo -e "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.\n"
  done
fi

# generate random number between 1 and 1000
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))

echo -e "Guess the secret number between 1 and 1000:"
read USER_GUESS

# check if user input is a number
while [[ ! $USER_GUESS =~ ^[0-9]+$ ]]
do
  echo -e "\nThat is not an integer, guess again:"
  read USER_GUESS
done


NUM_OF_GUESSES=1
while [[ $USER_GUESS -ne $SECRET_NUMBER ]]
do
  if [[ $USER_GUESS -lt $SECRET_NUMBER ]]
  then
    echo -e "\nIt's higher than that, guess again:"
    read USER_GUESS
  else
    echo -e "\nIt's lower than that, guess again:"
    read USER_GUESS
  fi
    ((NUM_OF_GUESSES++))
done

echo $($PSQL "SELECT games_played, best_game FROM users WHERE username = '$USERNAME'") |  while IFS="," read -r GAMES_PLAYED BEST_GAME
do
  if [[ -z $GAMES_PLAYED ]]
  then
    GAMES_PLAYED=0
  fi

  if [[ -z $BEST_GAME ]]
  then
    BEST_GAME=$NUM_OF_GUESSES
  fi
  
   UPDATE_uSER_RESULT=$($PSQL "UPDATE users SET games_played = $GAMES_PLAYED + 1, best_game = LEAST($BEST_GAME, $NUM_OF_GUESSES) WHERE username = '$USERNAME'")
done

echo "You guessed it in $NUM_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"