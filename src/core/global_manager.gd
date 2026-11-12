extends Node

var prices: Dictionary = {
 	"base_1": 5000,
 	"base_2": 7000,
 	"item_1": 1000,
 	"item_2": 1500
 }

var selection: Dictionary = {
 	"base": "base_1",
 	"item_1": 0,
 	"item_2": 0
 }

var current_total: int = 0

var ingredient_database: IngredientDatabase = preload("res://src/data/ingredient_database.tres")

var ingredients: Array[IngredientData]:
	get:
		return ingredient_database.ingredients

var pizza_selection: Dictionary = {
	"left": "",
	"right": ""
}
var pizza_total: int = 0


func _ready() -> void:
	EventBus.base_selected.connect(_on_base_selected)
	EventBus.item_added.connect(_on_item_added)
	EventBus.coupon_obtained.connect(_on_coupon_obtained)
	EventBus.ingredient_selected.connect(_on_ingredient_selected)

func _on_base_selected(base_id: String) -> void:
	selection["base"] = base_id
	_update_total()

func _on_item_added(item_id: String) -> void:
	# Asegura que el item exista en el diccionario antes de sumarle
	if selection.has(item_id):
		selection[item_id] += 1
		_update_total()

func _update_total() -> void:
	# 1. Obtener el precio de la base seleccionada
	current_total = prices[selection["base"]]
	
	# 2. Sumar la cantidad de items por su precio respectivo
	current_total += selection["item_1"] * prices["item_1"]
	current_total += selection["item_2"] * prices["item_2"]
	
	# 3. Emitir el resultado
	EventBus.total_changed.emit(current_total)

func _on_coupon_obtained(coupon: Dictionary) -> void:
	coupons.append(coupon)

	
# Ejemplo de la información de los cupones
#{
	#"value": 2000,
	#"minimum_purchase": 10000
#}
var coupons: Array[Dictionary] = []
	
func get_best_coupon(subtotal: int) -> Dictionary:
	var best_coupon := {}
 
	for coupon in coupons:
		if subtotal >= coupon["minimum_purchase"]:
			if best_coupon.is_empty():
				best_coupon = coupon
			elif coupon["value"] > best_coupon["value"]:
				best_coupon = coupon
 
	return best_coupon

func remove_coupon(coupon: Dictionary) -> void:
	if coupon in coupons:
		coupons.erase(coupon)

func _on_ingredient_selected(ingredient_id: String, half: int) -> void:
	var half_string = ""
	if half == 0:
		half_string="left"
	elif half == 1:
		half_string ="right"
	pizza_selection[half_string] = ingredient_id
	_update_pizza_total()


func _update_pizza_total() -> void:
	pizza_total = 0
	for ingredient_id in pizza_selection.values():
		for ingredient in ingredients:
			if ingredient.id == ingredient_id:
				pizza_total += ingredient.price
				break
	EventBus.pizza_total_changed.emit(pizza_total)
	
