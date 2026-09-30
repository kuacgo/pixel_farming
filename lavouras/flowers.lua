local S = core.get_translator("pixel_farming") 

core.register_alias("pixel_farming:seed_sunflower","pixel_farming:sunflower")
core.register_alias("pixel_farming:sunflower_1","pixel_farming:sunflower") -- subistiuir o final
core.register_alias("pixel_farming:sunflower_2","pixel_farming:sunflower")
core.register_alias("pixel_farming:sunflower_3","pixel_farming:sunflower")
core.register_alias("pixel_farming:sunflower_4","pixel_farming:sunflower")

function pixel_farming.register_flower(name,def)
core.register_node(name, { 
    description = def.description,
    drawtype = "plantlike",
    visual_scale = def.visual_scale, 
    tiles = {def.texture},
    inventory_image = def.texture,
    wield_image = def.texture,
    paramtype = "light",
    sunlight_propagates = true,
    walkable = false,
    buildable_to = true,
    groups = {snappy = 3, flammable = 2, flora = 1, attached_node = 1},
    sounds = default.node_sound_leaves_defaults(),
    selection_box = {
        type = "fixed",
        fixed = {-0.25, -0.5, -0.25, 0.25, 0.3, 0.25},
    },
})
end

function pixel_farming.register_decoration(node_p,biome_p,deco_p)
core.register_decoration({
    deco_type = "simple",
    place_on = {node_p},
    sidelen = 16,
    place_offset_y = 0,
    biomes = biome_p,
    flags = "place_center_x,place_center_z,force_placement,all_floors",
    fill_ratio = 0.004,
    y_max = 2000,
    y_min = 1,
    decoration = deco_p,
})
end

core.register_node("pixel_farming:sunflower", {
	description = S("Sunflower"),
	inventory_image = "sunflower.png",
	drawtype = "plantlike",
	paramtype = "light",
	paramtype2 = "plantlike",
	tiles = {"pixel_farming_sunflower_4.png"},
	visual_scale = 1.5, 
	groups = {snappy = 3,flammable = 1,flora=1},
	drop = "pixel_farming:sunflower_4",
	paramtype2 = "facedir",
	walkable = false, 
	on_place = core.rotate_node,
		
	selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, 1.0, 0.2}, 
        },
        collision_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, 1.0, 0.2}, 
        },
})

pixel_farming.register_flower("pixel_farming:flame_lily", {
description = "Flame Lily",
visual_scale = 2,
texture = "flowers_flame_lily.png",
})

pixel_farming.register_flower("pixel_farming:foxglove", {
description = "Foxglove",
visual_scale = 2,
texture = "flowers_foxglove_purple.png",
})


pixel_farming.register_flower("pixel_farming:lantana", {
description = "Lantana",
visual_scale = 1,
texture = "flowers_lantana.png",
})

pixel_farming.register_flower("pixel_farming:lavender", {
description = "Lavender",
visual_scale = 2,
texture = "flowers_lavender_flower.png",
})


---- DECORAÇÃO: ===========================================================================================================

pixel_farming.register_decoration("default:dirt_with_rainforest_litter",{"rainforest"},"pixel_farming:flame_lily")
pixel_farming.register_decoration("default:dirt_with_grass",{"deciduous_forest"},"pixel_farming:foxglove")
pixel_farming.register_decoration("default:dirt_with_grass",{"grassland"},"pixel_farming:lantana")
pixel_farming.register_decoration("default:dirt_with_grass",{"grassland"},"pixel_farming:lavender")
pixel_farming.register_decoration("default:dirt_with_grass",{"deciduous_forest","grassland"},"pixel_farming:sunflower")


---- RECIPES : ===============================================================================================================

core.register_craft({
	output = "dye:orange 4",
	recipe = {
		{"pixel_farming:flame_lily"}
	},
})

core.register_craft({
	output = "dye:pink 4",
	recipe = {
		{"pixel_farming:foxglove"}
	},
})

core.register_craft({
	output = "dye:magenta 4",
	recipe = {
		{"pixel_farming:lantana"}
	},
})

core.register_craft({
	output = "dye:violet 4",
	recipe = {
		{"pixel_farming:lavender"}
	},
})

core.register_craft({
	output = "dye:yellow 4",
	recipe = {
		{"pixel_farming:sunflower"}
	},
})

if core.get_modpath("flowerpot") then
	flowerpot.register_node("pixel_farming:flame_lily")
	flowerpot.register_node("pixel_farming:foxglove")
	flowerpot.register_node("pixel_farming:lantana")
	flowerpot.register_node("pixel_farming:lavender")
	flowerpot.register_node("pixel_farming:sunflower")
end


