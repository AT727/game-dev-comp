## ------------------------------------------------------------
## GameState.gd
## Global game manager (Autoloaded singleton)
## 
## PURPOSE:
##  - Stores shared game data such as money, debt, inventory, etc.
##  - Accessible from any scene using `GameState.variable_name`
##
## EXAMPLES:
##  GameState.money -= 100       # Spend money
##  GameState.add_money(500)     # Earn money
##  GameState.debt += 1000       # Increase debt
##
## HOW TO USE:
##  - Never create a new instance of GameState manually.
##  - Always access it globally as `GameState` (it’s autoloaded).
##
## SETUP:
##  - Added under Project → Project Settings → AutoLoad
##  - Node name: GameState
##
## ------------------------------------------------------------

#extends Node
#
#var money: int = 1000
#var debt: int = 5000
#
#func add_money(amount: int): money += amount
#func subtract_money(amount: int): money -= amount
#func pay_debt(amount: int):
	#var payment = min(amount, debt)
	#debt -= payment
	#money -= payment
	
	

extends Node

var money: int = 1000  # Starting money

func add_money(amount: int):
	money += amount
	print("Money added:", amount, "Total =", money)

func spend_money(amount: int) -> bool:
	if money >= amount:
		money -= amount
		print("Money spent:", amount, "Remaining =", money)
		return true
	else:
		print("Not enough money!")
		return false
