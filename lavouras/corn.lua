local S = core.get_translator("pixel_farming") 

farming.register_plant("pixel_farming:corn", {
	description = S("Corn Seed"),
	harvest_description = "corn",
	paramtype = "light",
	paramtype2 = "plantlike",  
	inventory_image = "corn_seed.png",
	steps = 5, --estagios
	minlight = 13,
	maxlight = default.LIGHT_MAX,
	fertility = {"grassland"},
	groups = {flammable = 4,not_in_creative_inventory = 1},
	place_param2 = 3,
	--drop = "",
	
	
})

core.register_craftitem("pixel_farming:corn", {
	description = S("Corn"),
	inventory_image = "corn.png",
	on_use = core.item_eat(1),

})

core.override_item("pixel_farming:corn_4", {    
        visual_scale = 2.0,      	
})

core.override_item("pixel_farming:corn_5", {    
        visual_scale = 2.0,      	
})

core.register_decoration({
	name = "pixel_farming:corn_5_dec",
	deco_type = "simple",
	place_on = {"default:dry_dirt_with_dry_grass"},
	sidelen = 16,
	fill_ratio = 0.001,	
	biomes = {"savanna"},	
	y_min = 1,
	y_max = 31000,
	decoration = "pixel_farming:corn_5",
})


