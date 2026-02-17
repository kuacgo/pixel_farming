
local S = minetest.get_translator("pixel_farming") 

farming.register_plant("pixel_farming:tomato", {
	description = S("Tomato Seed"),
	harvest_description = "tomato",
	paramtype = "light",
	paramtype2 = "plantlike",  
	inventory_image = "seed_tomato.png",
	steps = 5, --estagios
	minlight = 13,
	maxlight = default.LIGHT_MAX,
	fertility = {"grassland"},
	groups = {flammable = 4,not_in_creative_inventory = 1},
	place_param2 = 3,
	drop = "",
	
	
})

core.register_craftitem("pixel_farming:tomato", {
	description = S("Tomato"),
	inventory_image = "tomato.png",
	on_use = minetest.item_eat(1),
})

core.register_decoration({
	name = "pixel_farming:tomato_5_dec",
	deco_type = "simple",
	place_on = {"default:dirt_with_coniferous_litter"},
	sidelen = 16,
	fill_ratio = 0.01,	
	biomes = {"deciduous_forest", "coniferous_forest"},
	y_min = 1,
	y_max = 31000,
	decoration = "pixel_farming:tomato_5",
})

