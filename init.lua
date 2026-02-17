local path = core.get_modpath("pixel_farming")

pixel_farming = {}

dofile(path .. "/itens.lua")
-- LOAVOURAS : =======================================
dofile(path.."/lavouras/carrot.lua") 
dofile(path.."/lavouras/corn.lua") 
dofile(path.."/lavouras/melon.lua")
dofile(path.."/lavouras/potato.lua") 
dofile(path.."/lavouras/pumpkin.lua") 
dofile(path.."/lavouras/sunflower.lua") 
dofile(path.."/lavouras/tomato.lua") 

-- Cooking : ========================================
dofile(path .. "/cooking.lua")

-- COMPATIBILIDADE : ================================
dofile(path.."/suports.lua")

