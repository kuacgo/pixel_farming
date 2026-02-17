
local S = minetest.get_translator("pixel_farming") 

farming.register_plant("pixel_farming:carrot", {
	description = S("Carrot Seed"),
	harvest_description = "Carrot",
	paramtype = "light",
	paramtype2 = "plantlike",  
	inventory_image = "pixel_farming_carrot._seed.png",
	steps = 5, --estagios
	minlight = 13,
	maxlight = default.LIGHT_MAX,
	fertility = {"grassland"},
	groups = {flammable = 4,not_in_creative_inventory = 1},
	place_param2 = 3,
	drop = "",
	
	
})

core.register_craftitem("pixel_farming:carrot", {
	description = S("Carrot"),
	inventory_image = "pixel_farming_carrot.png",
	on_use = minetest.item_eat(2),

})
--[[
minetest.override_item("pixel_farming:carrot_5", {
	drop = "pixel_farming:carrot",	
})
]]

core.register_decoration({
	name = "pixel_farming:carrot_5_dec",
	deco_type = "simple",
	place_on = {"default:dirt_with_rainforest_litter"},
	sidelen = 16,
	fill_ratio = 0.01,	
	biomes = {"rainforest"},	
	y_min = 1,
	y_max = 31000,
	decoration = "pixel_farming:carrot_5",
})


