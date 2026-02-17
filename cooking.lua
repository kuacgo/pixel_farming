local S = core.get_translator("pixel_farming") 

-- IMGREDIENTES :
core.register_craftitem("pixel_farming:sugar", {
	description = S("Sugar"),
	inventory_image = "sugar.png",
	on_use = core.item_eat(1)
})

core.register_craft({
    type = "shapeless",
    output = "pixel_farming:sugar",
    recipe = {"default:papyrus"}
})

core.register_craftitem("pixel_farming:bowl", {
	description = S("Bowl"), 
	inventory_image = "bowl.png",
})

core.register_craft({
    type = "shaped",
    output = "pixel_farming:bowl",
    recipe = {
        {"","", ""},
        {"group:wood", "",  "group:wood"},
        {"", "group:wood",  ""}
    }
})

-- Foods: =================================================================================
-- Cookie :
core.register_craftitem("pixel_farming:cookie", {
	description = S("Cookie"),
	inventory_image = "cookie.png",
	--sound = {punch_use_air = "eat_food"},
	on_use = core.item_eat(10)
})

core.register_craft({
    output = "pixel_farming:cookie 4",
    recipe = {
        {"farming:flour","pixel_farming:sugar","farming:flour"},
        }
})

-- Vegetables Soup
core.register_craftitem("pixel_farming:vegetables_soup", {
	description = S("Vegetables Soup"),
	inventory_image = "vegetables_soup.png",
	on_use = core.item_eat(20,"pixel_farming:bowl")
})

core.register_craft({
    output = "pixel_farming:vegetables_soup 1",
    recipe = {
        {"pixel_farming:carrot","pixel_farming:potato","pixel_farming:tomato"},
        {"","pixel_farming:bowl",""},
        }
})

-- Apple Pie
core.register_craftitem("pixel_farming:apple_pie", {
	description = S("Apple Pie"),
	inventory_image = "apple_pie.png",
	--stack_max = 1,
	on_use = core.item_eat(15)
})


core.register_craft({
    output = "pixel_farming:apple_pie 6",
    recipe = {
        {"farming:flour","farming:flour","farming:flour"},
        {"default:apple","default:apple","default:apple"},
        {"pixel_farming:sugar","pixel_farming:sugar","pixel_farming:sugar"},
        }
})

----- Popcorn
core.register_craftitem("pixel_farming:popcorn", {
	description = S("Popcorn"),
	inventory_image = "Popcorn.png",
	on_use = core.item_eat(4)
})

core.register_craft({
	type  =  "cooking",
	recipe  = "pixel_farming:corn 4",
	output = "pixel_farming:popcorn"
})

-- Blueberry Tart:
core.register_craftitem("pixel_farming:blueberry_tart", {
	description = S("Blueberry Tart"),
	inventory_image = "blueberry_tart.png",
	--stack_max = 1,
	on_use = core.item_eat(10)
})

core.register_craft({
    output = "pixel_farming:blueberry_tart 3",
    recipe = {
        {"default:blueberries","farming:flour","pixel_farming:sugar"},
        }
})

