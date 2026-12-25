extends Control
var money := 16000
func buy(item, cost):
	if money >= cost: money -= cost; return true
	return false
func add_money(a): money += a
