extends Node
var money = 0
var money_to_get = 0

func AddMoneyToGet(amount):
	money_to_get += amount
	
func SubMoneyToGet(amount):
	money_to_get -= amount

func AddMoney(amount):
	money += amount
	
func SubMoney(amount):
	money -= amount
