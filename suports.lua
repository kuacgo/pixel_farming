if core.get_modpath("hunger_ng") ~= nil then

 	
 	hunger_ng.add_hunger_data('pixel_farming:carrot', {
		satiates = 2.0,
	})
	
	
	hunger_ng.add_hunger_data('pixel_farming:potato', {
		satiates = 2.0,
	})
	
	
	hunger_ng.add_hunger_data('pixel_farming:potato_baked', {
		satiates = 5.0,
	})
	
	
	-- PUMPKIN :
	hunger_ng.add_hunger_data('pixel_farming:pumpkin_slice', {
		satiates = 1.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:pumpkin_baked', {
		satiates = 3.0,
	})
	
	-- MELON :
	hunger_ng.add_hunger_data('pixel_farming:melon_slice', {
		satiates = 2.0,
	})
	
	-- TOMATO :
	hunger_ng.add_hunger_data('pixel_farming:tomato', {
		satiates = 1.0,
	})

	-- FOODS:
	hunger_ng.add_hunger_data('pixel_farming:cookie', {
		satiates = 8.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:apple_pie', {
		satiates = 15.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:blueberry_tart', {
		satiates = 10.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:sugar', {
		satiates = 1.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:corn', {
		satiates = 1.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:popcorn', {
		satiates = 4.0,
	})
	
	hunger_ng.add_hunger_data('pixel_farming:vegetables_soup', {
		satiates = 20.0,
		returns = "pixel_farming:bowl",
	})

	-- Vegetables soup :
	--[[
	hunger_ng.add_hunger_data('pixel_farming:vegetables_soup', {
		satiates = 10.0,
		-- heals =0,       -- cura
		returns = "teste:bowl", 
		
	})
	]]				
end

if core.get_modpath("bonemeal") ~= nil then

bonemeal:add_crop({
	{"pixel_farming:carrot_", 5, "pixel_farming:seed_carrot"},
	{"pixel_farming:corn_", 5, "pixel_farming:seed_corn"},
	{"pixel_farming:melon_", 5, "pixel_farming:seed_melon"},
	{"pixel_farming:potato_", 5, "pixel_farming:seed_potato"},
	{"pixel_farming:pumpkin_", 5, "pixel_farming:seed_pumpkin"},
	{"pixel_farming:tomato_", 5, "pixel_farming:seed_tomato"},	
})

bonemeal:add_deco({
	{"default:dirt_with_dry_grass", {"default:grass_1", ""},{"pixel_farming:lantana", "pixel_farming:lavender","pixel_farming:foxglove","pixel_farming:sunflower"}},
	{"default:dirt_with_rainforest_litter", {"default:grass_1", ""},{"pixel_farming:flame_lily"}}
})

end
