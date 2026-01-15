/workspaces/Christian-mambukecuts/scripts/extends Node3D
class_name CraftingManager

# Crafting recipes
var recipes = {
	"wood_plank": {
		"result": "wood_plank",
		"count": 4,
		"ingredients": {
			"wood": 1
		}
	},
	"stick": {
		"result": "stick",
		"count": 4,
		"ingredients": {
			"wood_plank": 2
		}
	},
	"wooden_pickaxe": {
		"result": "wooden_pickaxe",
		"count": 1,
		"ingredients": {
			"wood_plank": 3,
			"stick": 2
		}
	},
	"stone_pickaxe": {
		"result": "stone_pickaxe",
		"count": 1,
		"ingredients": {
			"stone": 3,
			"stick": 2
		}
	},
	"torch": {
		"result": "torch",
		"count": 4,
		"ingredients": {
			"stick": 1,
			"coal": 1
		}
	},
	"chest": {
		"result": "chest",
		"count": 1,
		"ingredients": {
			"wood_plank": 8
		}
	}
}

func can_craft(recipe_id: String, inventory: Dictionary) -> bool:
	if recipe_id not in recipes:
		return false
	
	var recipe = recipes[recipe_id]
	for ingredient in recipe["ingredients"]:
		if ingredient not in inventory or inventory[ingredient] < recipe["ingredients"][ingredient]:
			return false
	return true

func craft(recipe_id: String, inventory: Dictionary):
	if not can_craft(recipe_id, inventory):
		return false
	
	var recipe = recipes[recipe_id]
	
	# Remove ingredients
	for ingredient in recipe["ingredients"]:
		inventory[ingredient] -= recipe["ingredients"][ingredient]
	
	# Add result
	if recipe["result"] not in inventory:
		inventory[recipe["result"]] = 0
	inventory[recipe["result"]] += recipe["count"]
	
	return true

func get_recipe_list() -> Array:
	return recipes.keys()

func get_recipe_details(recipe_id: String) -> Dictionary:
	if recipe_id in recipes:
		return recipes[recipe_id]
	return {}
