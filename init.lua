
---=================================================================================
-- 1. Runestone
---=================================================================================
minetest.register_node("medieval_details:Runestone", {
    description = "Runestone",
    tiles = {"slate_tiles.png"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Runestone 4",
    recipe = {
        {"default:stone", "default:cobble"},
        {"default:cobble", "default:cobble"},
    }
})

-- Runestone Brick
minetest.register_node("medieval_details:Runestone_Brick", {
    description = "Runestone Brick",
    tiles = {"default_stone_brick.png^[colorize:#586f89:110"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Runestone_Brick 4",
    recipe = {
        {"medieval_details:Runestone", "medieval_details:Runestone"},
        {"medieval_details:Runestone", "medieval_details:Runestone"},
    }
})

---=================================================================================
-- 2. Desert Runestone
---=================================================================================
local modname = "medieval_details"

minetest.register_node(modname .. ":Desert_Runestone", {
    description = "Desert Runestone",
    tiles = {"slate_tiles.png^[contrast:30^[colorize:#663a22:150"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = modname .. ":Desert_Runestone 4",
    recipe = {
        {"default:cobble", "default:desert_cobble"},
        {"default:desert_cobble", "default:cobble"},
    }
})

-- Desert Runestone Brick
minetest.register_node(modname .. ":Desert_Runestone_Brick", {
    description = "Desert Runestone Brick",
    tiles = {"default_stone_brick.png^[contrast:30^[colorize:#663a22:150"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = modname .. ":Desert_Runestone_Brick 4",
    recipe = {
        {modname .. ":Desert_Runestone", modname .. ":Desert_Runestone"},
        {modname .. ":Desert_Runestone", modname .. ":Desert_Runestone"},
    }
})
---=================================================================================
-- 3. Verdigris Runestone
---=================================================================================
minetest.register_node("medieval_details:Verdigris_Runestone", {
    description = "Verdigris Runestone",
    tiles = {"slate_tiles.png^[multiply:#e3c896"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = modname .. ":Verdigris_Runestone 4",
    recipe = {
        {"group:cobble", "default:leaves"},
        {"default:leaves", "group:cobble"},
    }
})

-- Verdigris Runestone Brick
minetest.register_node("medieval_details:Verdigris_Runestone_Brick", {
    description = "Verdigris Runestone Brick",
    tiles = {"default_stone_brick.png^[multiply:#b9c99a"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = modname .. ":Verdigris_Runestone_Brick 4",
    recipe = {
        {"medieval_details:Verdigris_Runestone", "medieval_details:Verdigris_Runestone"},
        {"medieval_details:Verdigris_Runestone", "medieval_details:Verdigris_Runestone"},
    }
})
---=================================================================================
-- 4. Slate Runestone
---=================================================================================
minetest.register_node("medieval_details:Slate_Runestone", {
    description = "Slate Runestone",
    tiles = {"slate_tiles.png^[multiply:#7c8a96"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Slate_Runestone 4",
    recipe = {
        {"default:gravel", "default:cobble"},
        {"default:cobble", "default:cobble"},
    }
})

-- Slate Runestone Brick
minetest.register_node("medieval_details:Slate_Runestone_Brick", {
    description = "Slate Runestone Brick",
    tiles = {"default_stone_brick.png^[multiply:#7c8a96"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Slate_Runestone_Brick 4",
    recipe = {
        {"medieval_details:Slate_Runestone", "medieval_details:Slate_Runestone"},
        {"medieval_details:Slate_Runestone", "medieval_details:Slate_Runestone"},
    }
})
---=================================================================================
-- 5. Sandstone Runestone
---=================================================================================
minetest.register_node("medieval_details:Sandstone_Runestone", {
    description = "Sandstone Runestone",
    tiles = {"slate_tiles.png^[colorize:#e4be82:170"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Sandstone_Runestone 4",
    recipe = {
        {"default:cobble", "default:sand"},
        {"default:sand", "default:cobble"},
    }
})

-- Sandstone Runestone Brick
minetest.register_node("medieval_details:Sandstone_Runestone_Brick", {
    description = "Sandstone Runestone Brick",
    tiles = {"default_stone_brick.png^[colorize:#e4be82:170"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Sandstone_Runestone_Brick 4",
    recipe = {
        {"medieval_details:Sandstone_Runestone", "medieval_details:Sandstone_Runestone"},
        {"medieval_details:Sandstone_Runestone", "medieval_details:Sandstone_Runestone"},
    }
})

if minetest.global_exists("stairsplus") then
    local runestones = {
        {"Runestone", "slate_tiles.png"},
        {"Desert_Runestone", "slate_tiles.png^[contrast:30^[colorize:#663a22:150"},
        {"Verdigris_Runestone", "slate_tiles.png^[multiply:#e3c896"},
        {"Slate_Runestone", "slate_tiles.png^[multiply:#7c8a96"},
        {"Sandstone_Runestone", "slate_tiles.png^[colorize:#e4be82:170"},
    }

    for _, data in ipairs(runestones) do
        local name = data[1]
        local tile = data[2]

        stairsplus:register_all("medieval_details", name, "medieval_details:" .. name, {
            description = name:gsub("_", " "),
            tiles = {tile},
            groups = {cracky = 3, stone = 1},
            sounds = default.node_sound_stone_defaults(),
        })
    end
end



-- =============================================================================
-- WOODEN STOOLS & BENCHES
-- =============================================================================

local modname = "medieval_details"


local function get_wood_sounds()
    if default and default.node_sound_wood_defaults then
        return default.node_sound_wood_defaults()
    elseif minetest.node_sound_wood_defaults then
        return minetest.node_sound_wood_defaults()
    end
    return nil
end


local wood_types = {
    { suffix = "wood",        desc = "Wooden",        texture = "default_wood.png",        material = "default:wood" },
    { suffix = "pine",        desc = "Pine Wood",     texture = "default_pine_wood.png",   material = "default:pine_wood" },
    { suffix = "acacia",      desc = "Acacia Wood",   texture = "default_acacia_wood.png", material = "default:acacia_wood" },
    { suffix = "aspen",       desc = "Aspen Wood",    texture = "default_aspen_wood.png",  material = "default:aspen_wood" },
    { suffix = "junglewood",  desc = "Jungle Wood",   texture = "default_junglewood.png",  material = "default:junglewood" }
}


local active_sitters = {}


minetest.register_globalstep(function(dtime)
    for player_name, pos in pairs(active_sitters) do
        local player = minetest.get_player_by_name(player_name)
        if player then
            if player_api and player_api.set_animation then
                player_api.set_animation(player, "sit")
            end
        else
            active_sitters[player_name] = nil
        end
    end
end)


-- SITTING FUNCTIONALITY HANDLER

local function handle_sit(pos, clicker)
    if not clicker or not clicker:is_player() then return end
    
    local player_name = clicker:get_player_name()
    local meta = minetest.get_meta(pos)
    local current_sitter = meta:get_string("sitter")
    
    
    if current_sitter ~= "" then
        if current_sitter == player_name then
            meta:set_string("sitter", "")
            active_sitters[player_name] = nil
            

            clicker:set_physics_override({
                speed = 1,
                jump = 1,
                gravity = 1
            })
            
            
            clicker:set_eye_offset({x = 0, y = 0, z = 0}, {x = 0, y = 0, z = 0})
            
            
            if player_api and player_api.set_animation then
                player_api.set_animation(clicker, "stand")
            end
            
            
            clicker:set_pos({x = pos.x, y = pos.y + 0.5, z = pos.z})
        else
            minetest.chat_send_player(player_name, "This seat is already taken!")
        end
        return
    end
    
    
    meta:set_string("sitter", player_name)
    active_sitters[player_name] = pos
    
   
    clicker:set_pos({x = pos.x, y = pos.y + 0.3, z = pos.z})
    
    
    clicker:set_physics_override({
        speed = 0,
        jump = 0,
        gravity = 1
    })
    
    
    clicker:set_eye_offset({x = 0, y = -2, z = 0}, {x = 0, y = -2, z = 0})
    
    
    if player_api and player_api.set_animation then
        player_api.set_animation(clicker, "sit")
    end
end


-- =============================================================================
-- WOODEN STOOLS
-- =============================================================================

for _, wood in ipairs(wood_types) do
    local wood_sounds = get_wood_sounds()

    minetest.register_node(modname .. ":stool_" .. wood.suffix, {
        description = wood.desc .. " Stool",
        drawtype = "nodebox",
        paramtype = "light",
        paramtype2 = "facedir",
        tiles = { wood.texture },
        groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3, flammable = 3},
        sounds = wood_sounds,
        node_box = {
            type = "fixed",
            fixed = {
                { -0.3125,  0.1250, -0.3125,  0.3125,  0.2500,  0.3125 }, 
                { -0.2500, -0.5000, -0.2500, -0.1250,  0.1250, -0.1250 }, 
                {  0.1250, -0.5000, -0.2500,  0.2500,  0.1250, -0.1250 }, 
                { -0.2500, -0.5000,  0.1250, -0.1250,  0.1250,  0.2500 }, 
                {  0.1250, -0.5000,  0.1250,  0.2500,  0.1250,  0.2500 }, 
                { -0.1250, -0.1875, -0.2500,  0.1250, -0.1250, -0.1875 }, 
                { -0.1250, -0.1875,  0.1875,  0.1250, -0.1250,  0.2500 }, 
                { -0.2500, -0.1875, -0.1250, -0.1875, -0.1250,  0.1250 }, 
                {  0.1875, -0.1875, -0.1250,  0.2500, -0.1250,  0.1250 }, 
            }
        },
        selection_box = {
            type = "fixed",
            fixed = { -0.3125, -0.5000, -0.3125,  0.3125,  0.2500,  0.3125 }
        },
        on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
            handle_sit(pos, clicker)
            return itemstack
        end,
        on_destruct = function(pos)
            local meta = minetest.get_meta(pos)
            local current_sitter = meta:get_string("sitter")
            if current_sitter ~= "" then
                active_sitters[current_sitter] = nil
                local player = minetest.get_player_by_name(current_sitter)
                if player then 
                    player:set_physics_override({speed = 1, jump = 1, gravity = 1})
                    player:set_eye_offset({x = 0, y = 0, z = 0}, {x = 0, y = 0, z = 0})
                    if player_api and player_api.set_animation then
                        player_api.set_animation(player, "stand")
                    end
                end
            end
        end
    })

    minetest.register_craft({
        output = modname .. ":stool_" .. wood.suffix .. " 1",
        recipe = {
            { "",            wood.material,   ""            },
            { "default:stick",  "",             "default:stick" },
            { "default:stick",  "",             "default:stick" }
        }
    })
end


-- =============================================================================
-- WOODEN BENCHES
-- =============================================================================

for _, wood in ipairs(wood_types) do
    local wood_sounds = get_wood_sounds()

    minetest.register_node(modname .. ":bench_" .. wood.suffix, {
        description = wood.desc .. " Bench",
        drawtype = "nodebox",
        paramtype = "light",
        paramtype2 = "facedir",
        tiles = { wood.texture },
        groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3, flammable = 3},
        sounds = wood_sounds,
        node_box = {
            type = "fixed",
            fixed = {
                { -0.5000,  0.1250, -0.3125,  0.5000,  0.2500,  0.3125 }, 
                { -0.4375, -0.5000, -0.2500, -0.3125,  0.1250, -0.1250 }, 
                {  0.3125, -0.5000, -0.2500,  0.4375,  0.1250, -0.1250 }, 
                { -0.4375, -0.5000,  0.1250, -0.3125,  0.1250,  0.2500 }, 
                {  0.3125, -0.5000,  0.1250,  0.4375,  0.1250,  0.2500 }, 
                { -0.3125, -0.1875, -0.2500,  0.3125, -0.1250, -0.1875 }, 
                { -0.3125, -0.1875,  0.1875,  0.3125, -0.1250,  0.2500 }, 
                { -0.4375, -0.1875, -0.1250, -0.3750, -0.1250,  0.1250 }, 
                {  0.3750, -0.1875, -0.1250,  0.4375, -0.1250,  0.1250 }, 
            }
        },
        selection_box = {
            type = "fixed",
            fixed = { -0.5000, -0.5000, -0.3125,  0.5000,  0.2500,  0.3125 }
        },
        on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
            handle_sit(pos, clicker)
            return itemstack
        end,
        on_destruct = function(pos)
            local meta = minetest.get_meta(pos)
            local current_sitter = meta:get_string("sitter")
            if current_sitter ~= "" then
                active_sitters[current_sitter] = nil
                local player = minetest.get_player_by_name(current_sitter)
                if player then 
                    player:set_physics_override({speed = 1, jump = 1, gravity = 1})
                    player:set_eye_offset({x = 0, y = 0, z = 0}, {x = 0, y = 0, z = 0})
                    if player_api and player_api.set_animation then
                        player_api.set_animation(player, "stand")
                    end
                end
            end
        end
    })

    minetest.register_craft({
        output = modname .. ":bench_" .. wood.suffix .. " 1",
        recipe = {
            { modname .. ":stool_" .. wood.suffix, modname .. ":stool_" .. wood.suffix, "" }
        }
    })
end

-- terracotta_mug
minetest.register_node("medieval_details:Terracotta_mug", {
    description = "Ceramic Terracotta Mug",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = { "mug1.2.png" },
    groups = {snappy = 2, oddly_breakable_by_hand = 3},
    sounds = minetest.node_sound_stone_defaults and minetest.node_sound_stone_defaults() or nil,
    node_box = {
        type = "fixed",
        fixed = {
            
            { -0.1875, -0.5000, -0.1875,  0.1875, -0.4375,  0.1875 }, 
            
           
            { -0.1875, -0.4375, -0.1875, -0.1250,  0.0625,  0.1875 }, -- Left wall
            {  0.1250, -0.4375, -0.1875,  0.1875,  0.0625,  0.1875 }, -- Right wall
            { -0.1250, -0.4375,  0.1250,  0.1250,  0.0625,  0.1875 }, -- Back wall
            { -0.1250, -0.4375, -0.1875,  0.1250,  0.0625, -0.1250 }, -- Front wall
            
            --  Handle
            { -0.3125, -0.3125, -0.0625, -0.1875, -0.2500,  0.0625 }, 
            { -0.3125, -0.2500, -0.0625, -0.2500, -0.0625,  0.0625 }, 
            { -0.3125, -0.0625, -0.0625, -0.1875,  0.0000,  0.0625 },
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.3125, -0.5000, -0.1875,  0.1875,  0.0625,  0.1875 }
    }
})

-- Recipe
minetest.register_craft({
    output = "medieval_details:ceramic_mug 2",
    recipe = {
        {"", "",                     ""},
        {"default:desert_stone", "",                     "default:desert_stone"},
        {"default:desert_stone", "default:desert_stone", "default:desert_stone"}
    }
})

-- medieval_details:ceramic_mug
minetest.register_node("medieval_details:ceramic_mug", {
    description = "Ceramic Mug",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = { "mug2.1.png" },
    groups = {snappy = 2, oddly_breakable_by_hand = 3},
    sounds = minetest.node_sound_stone_defaults and minetest.node_sound_stone_defaults() or nil,
    node_box = {
        type = "fixed",
        fixed = {
            
            { -0.1875, -0.5000, -0.1875,  0.1875, -0.4375,  0.1875 }, 
            
           
            { -0.1875, -0.4375, -0.1875, -0.1250,  0.0625,  0.1875 }, 
            {  0.1250, -0.4375, -0.1875,  0.1875,  0.0625,  0.1875 }, 
            { -0.1250, -0.4375,  0.1250,  0.1250,  0.0625,  0.1875 }, 
            { -0.1250, -0.4375, -0.1875,  0.1250,  0.0625, -0.1250 }, 
            
           
            { -0.3125, -0.3125, -0.0625, -0.1875, -0.2500,  0.0625 },
            { -0.3125, -0.2500, -0.0625, -0.2500, -0.0625,  0.0625 },
            { -0.3125, -0.0625, -0.0625, -0.1875,  0.0000,  0.0625 },
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.3125, -0.5000, -0.1875,  0.1875,  0.0625,  0.1875 }
    }
})

-- Crafting Recipe
minetest.register_craft({
    output = "medieval_details:tawny_ceramic_mug 2",
    recipe = {
        {"", "",                         ""},
        {"default:desert_sandstone", "",                         "default:desert_sandstone"},
        {"default:desert_sandstone", "default:desert_sandstone", "default:desert_sandstone"}
    }
})



local modname = "medieval_details"
local wood_sounds = minetest.node_sound_wood_defaults and minetest.node_sound_wood_defaults() or nil

-- =============================================================================
-- 1. WOODEN BUCKET
-- =============================================================================
minetest.register_node(modname .. ":wooden_bucket", {
    description = "Wooden Bucket",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = {
        "default_wood.png" 
    },
    groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3},
    sounds = wood_sounds,
    node_box = {
        type = "fixed",
        fixed = {
            
            { -0.3125, -0.5000, -0.3125,  0.3125, -0.4375,  0.3125 }, 
            
            
            { -0.3125, -0.4375, -0.3125, -0.2500, -0.0625,  0.3125 }, 
            {  0.2500, -0.4375, -0.3125,  0.3125, -0.0625,  0.3125 }, 
            { -0.2500, -0.4375,  0.2500,  0.2500, -0.0625,  0.3125 }, 
            { -0.2500, -0.4375, -0.3125,  0.2500, -0.0625, -0.2500 },             
         
            { -0.3125, -0.0625, -0.0625, -0.2500,  0.1875,  0.0625 }, 
            {  0.2500, -0.0625, -0.0625,  0.3125,  0.1875,  0.0625 }, 
            { -0.2500,  0.1250, -0.0625,  0.2500,  0.1875,  0.0625 }, 
        }
    },
})


-- =============================================================================
-- 2. THE WICKER BASKET
-- =============================================================================
minetest.register_node(modname .. ":wicker_basket", {
    description = "Wicker Basket",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = {
        "default_dry_grass.png" 
    },
    groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3, flammable = 3},
    sounds = wood_sounds,
    node_box = {
        type = "fixed",
        
        fixed = {
           
            { -0.3750, -0.5000, -0.3750,  0.3750, -0.4375,  0.3750 }, 
            
            
            { -0.3750, -0.4375, -0.3750, -0.3125,  0.0000,  0.3750 }, -- Left wall panel
            {  0.3125, -0.4375, -0.3750,  0.3750,  0.0000,  0.3750 }, -- Right wall panel
            { -0.3125, -0.4375,  0.3125,  0.3125,  0.0000,  0.3750 }, -- Back wall panel
            { -0.3125, -0.4375, -0.3750,  0.3125,  0.0000, -0.3125 }, -- Front wall panel
            
            -- Wide Handle Arching Across the Entire Top Opening
            { -0.3750,  0.0000, -0.0625, -0.3125,  0.3125,  0.0625 }, -- Left handle post
            {  0.3125,  0.0000, -0.0625,  0.3750,  0.3125,  0.0625 }, -- Right handle post
            { -0.3125,  0.2500, -0.0625,  0.3125,  0.3125,  0.0625 }, -- Top cross handle grip
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.3750, -0.5000, -0.3750,  0.3750,  0.3125,  0.3750 }
    },
})


-- RECIPES


-- Wooden Bucket Recipe
minetest.register_craft({
    output = modname .. ":wooden_bucket 1",
    recipe = {
        {"",          "",             ""},
        {"default:stick", "",             "default:stick"},
        {"",                    "group:wood",   ""}
    }
})

-- Wicker Basket Recipe 
minetest.register_craft({
    output = modname .. ":wicker_basket 1",
    recipe = {
        {"default:stick",       "default:stick",       "default:stick"},
        {"default:dry_grass_1", "",                    "default:dry_grass_1"},
        {"", "", ""}
    }
})

--==================================================================================
-- Harvest Pumpkin 
--==================================================================================

minetest.register_node("medieval_details:harvest_pumpkin", {
    description = "Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_top.png",    
        "harvest_pumpkin_bottom.png", 
        "harvest_pumpkin_side.png",   
        "harvest_pumpkin_side.png",   
        "harvest_pumpkin_side.png",   
        "harvest_pumpkin_side.png",   
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    

    node_box = {
        type = "fixed",
        fixed = {
            {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}
    },
})

-- Recipe: 
minetest.register_craft({
    output = "medieval_details:harvest_pumpkin",
    recipe = {
        {"default:dry_shrub"},
        {"default:clay_lump"},
        {"default:stick"},
    }
})
-- ==========================================
-- Tiny Harvest Pumpkin 
-- ==========================================
minetest.register_node("medieval_details:tiny_harvest_pumpkin", {
    description = "Tiny Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_top.png",
        "harvest_pumpkin_bottom.png",
        "harvest_pumpkin_side.png",
        "harvest_pumpkin_side.png",
        "harvest_pumpkin_side.png",
        "harvest_pumpkin_side.png",
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    node_box = {
        type = "fixed",
        fixed = {{-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}}
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}
    },
})

-- Crafting Recipe: 
minetest.register_craft({
    output = "medieval_details:tiny_harvest_pumpkin 3",
    recipe = {
        {"medieval_details:harvest_pumpkin"}
    }
})
-- ==========================================
-- White Harvest Pumpkin
-- ==========================================
minetest.register_node("medieval_details:harvest_pumpkin_white", {
    description = "White Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_white_top.png", 
        "harvest_pumpkin_white_bottom.png",    
        "harvest_pumpkin_white_side.png",     
        "harvest_pumpkin_white_side.png",      
        "harvest_pumpkin_white_side.png",     
        "harvest_pumpkin_white_side.png",   
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Regular harvest pumpkin sizing
    node_box = {
        type = "fixed",
        fixed = {
            {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}
    },
})

-- ==========================================
-- Crafting Recipe for White Harvest Pumpkin
-- ==========================================
minetest.register_craft({
    output = "medieval_details:harvest_pumpkin_white",
    recipe = {
        {"medieval_details:harvest_pumpkin"},
        {"dye:white"},
    }
})
-- ==========================================
-- Tiny White Harvest Pumpkin 
-- ==========================================
minetest.register_node("medieval_details:tiny_harvest_pumpkin_white", {
    description = "Tiny White Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_white_top.png", 
        "harvest_pumpkin_white_bottom.png",    
        "harvest_pumpkin_white_side.png",      
        "harvest_pumpkin_white_side.png",      
        "harvest_pumpkin_white_side.png",      
        "harvest_pumpkin_white_side.png",      
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {{-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}}
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}
    },
})

-- ==========================================
-- Crafting Recipe for Tiny White Pumpkins
-- ==========================================

minetest.register_craft({
    output = "medieval_details:tiny_harvest_pumpkin_white 3",
    recipe = {
        {"medieval_details:harvest_pumpkin_white"}
    }
})
-- ==========================================
-- Pale Harvest Pumpkin 
-- ==========================================
minetest.register_node("medieval_details:harvest_pumpkin_pale", {
    description = "Pale Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_pale_top.png", 
        "harvest_pumpkin_bottom.png",   
        "harvest_pumpkin_pale_side.png",    
        "harvest_pumpkin_pale_side.png",    
        "harvest_pumpkin_pale_side.png",     
        "harvest_pumpkin_pale_side.png",     
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Regular harvest pumpkin sizing
    node_box = {
        type = "fixed",
        fixed = {
            {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}
    },
})

-- ==========================================
-- Crafting Recipe for Pale Harvest Pumpkin
-- ==========================================

minetest.register_craft({
    output = "medieval_details:harvest_pumpkin_pale",
    recipe = {
        {"medieval_details:harvest_pumpkin"},
        {"dye:yellow"},
    }
})
-- ==========================================
-- Tiny Pale Harvest Pumpkin 
-- ==========================================
minetest.register_node("medieval_details:tiny_harvest_pumpkin_pale", {
    description = "Tiny Pale Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_pale_top.png",    
        "harvest_pumpkin_pale_bottom.png", 
        "harvest_pumpkin_pale_side.png",   
        "harvest_pumpkin_pale_side.png",   
        "harvest_pumpkin_pale_side.png",   
        "harvest_pumpkin_pale_side.png",   
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    

    node_box = {
        type = "fixed",
        fixed = {{-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}}
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}
    },
})

-- ==========================================
-- Crafting Recipe for Tiny Pale Pumpkins
-- ==========================================

minetest.register_craft({
    output = "medieval_details:tiny_harvest_pumpkin_pale 3",
    recipe = {
        {"medieval_details:harvest_pumpkin_pale"}
    }
})

-- ==========================================
-- Archery Target
-- ==========================================
minetest.register_node("medieval_details:archery_target", {
    description = "Archery Target",
    drawtype = "nodebox",
    tiles = {
        "mediaval_target_side.png",        
        "mediaval_target_side.png",         
        "mediaval_target_side.png",         
        "mediaval_target_side.png",         
        "archery_target.png",      
        "archery_target.png",      
    },
    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 3},
    sounds = default.node_sound_wood_defaults(),
    

    node_box = {
        type = "fixed",
        fixed = {
            {-0.35, -0.5, 0.3,  0.35,  0.5, 0.5},
            {-0.5,  -0.35, 0.3, 0.5,   0.35, 0.5}, 
            {-0.42, -0.42, 0.3, 0.42,  0.42, 0.5}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.5, -0.5, 0.3, 0.5, 0.5, 0.5}
    },
minetest.register_craft({
    output = "medieval_details:archery_target",
    recipe = {
        {"", "default:stick", ""},
        {"default:stick", "dye:red", "default:stick"},
        {"", "default:stick", ""},
    }
})
})

-- ==========================================
-- Iron Cauldron
-- ==========================================
minetest.register_node("medieval_details:cauldron", {
    description = "Cauldron",
    drawtype = "nodebox",
    tiles = {
        "default_coal_block.png", 
        "default_coal_block.png", 
        "default_coal_block.png", 
    },
    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,
    groups = {cracky = 2, choppy = 2, oddly_breakable_by_hand = 2},
    sounds = default.node_sound_metal_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {

            {-0.32, -0.35, -0.38,  0.32,  0.12, -0.32}, -- Back wall
            {-0.32, -0.35,  0.32,  0.32,  0.12,  0.38}, -- Front wall
            {-0.38, -0.35, -0.32, -0.32,  0.12,  0.32}, -- Left wall
            { 0.32, -0.35, -0.32,  0.38,  0.12,  0.32}, -- Right wall
            

            {-0.38, -0.35, -0.38, -0.32,  0.12, -0.32},
            { 0.32, -0.35, -0.38,  0.38,  0.12, -0.32},
            {-0.38, -0.35,  0.32, -0.32,  0.12,  0.38},
            { 0.32, -0.35,  0.32,  0.38,  0.12,  0.38},
            

            {-0.35,  0.12, -0.41,  0.35,  0.18, -0.35}, -- Back rim
            {-0.35,  0.12,  0.35,  0.35,  0.18,  0.41}, -- Front rim
            {-0.41,  0.12, -0.35, -0.35,  0.18,  0.35}, -- Left rim
            { 0.35,  0.12, -0.35,  0.41,  0.18,  0.35}, -- Right rim
            {-0.41,  0.12, -0.41, -0.35,  0.18, -0.35}, -- Top-left rim corner
            { 0.35,  0.12, -0.41,  0.41,  0.18, -0.35}, -- Top-right rim corner
            {-0.41,  0.12,  0.35, -0.35,  0.18,  0.41}, -- Bottom-left rim corner
            { 0.35,  0.12,  0.35,  0.41,  0.18,  0.41}, -- Bottom-right rim corner


            {-0.32, -0.3, -0.32, 0.32, -0.25, 0.32},
            

            {-0.38, -0.5, -0.38, -0.20, -0.25, -0.20}, -- Front-left foot
            { 0.20, -0.5, -0.38,  0.38, -0.25, -0.20}, -- Front-right foot
            {-0.38, -0.5,  0.20, -0.20, -0.25,  0.38}, -- Back-left foot
            { 0.20, -0.5,  0.20,  0.38, -0.25,  0.38}, -- Back-right foot
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.42, -0.5, -0.42, 0.42, 0.2, 0.42}
    },
})

-- Crafting Recipe:
minetest.register_craft({
    output = "medieval_details:cauldron",
    recipe = {
        {"", "", ""},
        {"default:steel_ingot", "", "default:steel_ingot"},
        {"", "default:steel_ingot", ""},
    }
})

-- TABLE

minetest.register_node("medieval_details:table", {
    description = "Medieval Table",
    drawtype = "nodebox",
    tiles = {
        "table5.png",
        "table5.png",
        "table5.png^[transformR90",
        "table5.png^[transformR90",
        "table5.png^[transformR90",
        "table5.png^[transformR90",
    },
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2},
    sounds = default.node_sound_wood_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {

            {-0.5, 0.3, -0.5, 0.5, 0.5, 0.5},
            
            
            {-0.45, -0.5, -0.45, -0.35, 0.3, -0.35}, 
            { 0.35, -0.5, -0.45,  0.45, 0.3, -0.35}, 
            {-0.45, -0.5,  0.35, -0.35, 0.3,  0.45}, 
            { 0.35, -0.5,  0.35,  0.45, 0.3,  0.45}, 
            

            {-0.45, -0.2, -0.35, -0.35, -0.1,  0.35}, 
            { 0.35, -0.2, -0.35,  0.35, -0.1,  0.35}, 
            {-0.35, -0.2, -0.45,  0.35, -0.1, -0.35}, 
            {-0.35, -0.2,  0.35,  0.35, -0.1,  0.45}, 
        }
    },
})
minetest.register_craft({
    output = "medieval_details:table",
    recipe = {
        {"group:wood", "group:wood"},
        {"default:stick", "default:stick"},
    }
})

-- =============================================================================
-- SODA BREAD
-- =============================================================================
minetest.register_node(modname .. ":soda_bread", {
    description = "Soda Bread",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,
    tiles = {
        "breadtop3.png",   
        "breadside2.png",  
        "breadside2.png",  
        "breadside2.png",  
        "breadside2.png",  
        "breadside2.png"   
    },
    groups = {oddly_breakable_by_hand = 3, flammable = 2},
    sounds = default.node_sound_defaults(),
    node_box = {
        type = "fixed",
        fixed = {
            
            { -0.1875, -0.5, -0.1875,  0.1875, -0.3125,  0.1875 },
            { -0.2500, -0.5, -0.1875, -0.1875, -0.3125,  0.1875 }, 
            {  0.1875, -0.5, -0.1875,  0.2500, -0.3125,  0.1875 }, 
            { -0.1875, -0.5, -0.2500,  0.1875, -0.3125, -0.1875 }, 
            { -0.1875, -0.5,  0.1875,  0.1875, -0.3125,  0.2500 }, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.25, -0.5, -0.25, 0.25, -0.3125, 0.25 }
    },


    on_use = function(itemstack, user, pointed_thing)
        if user then
            local current_hp = user:get_hp()
            local max_hp = user:get_properties().hp_max or 20
            

            if current_hp >= max_hp then
                return itemstack
            end


            user:set_hp(math.min(current_hp + 6, max_hp))
            

            minetest.sound_play("default_eat_soft", {to_player = user:get_player_name(), gain = 1.0}, true)
            

            itemstack:take_item()
            return itemstack
        end
    end,

}) -- <-- Closes minetest.register_node

-- =============================================================================
-- CHEESE WHEEL
-- =============================================================================
minetest.register_node("medieval_details:cheese_wheel", {
    description = "Cheese Wheel",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    tiles = {
        "cheese1.png",    
        "cheese1.png",    
        "cheeseside.png", 
        "cheeseside.png", 
        "cheeseside.png", 
        "cheeseside.png", 
    },
    groups = {oddly_breakable_by_hand = 3, flammable = 2},
    sounds = default.node_sound_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {
            
            { -0.1875, -0.5, -0.1875,  0.1875, -0.3125,  0.1875 },
            
           
            { -0.2500, -0.5, -0.1250, -0.1875, -0.3125,  0.1250 }, 
            {  0.1875, -0.5, -0.1250,  0.2500, -0.3125,  0.1250 }, 
            { -0.1250, -0.5, -0.2500,  0.1250, -0.3125, -0.1875 }, 
            { -0.1250, -0.5,  0.1875,  0.1250, -0.3125,  0.2500 }, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.25, -0.5, -0.25, 0.25, -0.3125, 0.25 }
    },
    
    on_use = function(itemstack, user, pointed_thing)
        if user then
            local hp = user:get_hp()
            local hp_max = user:get_properties().hp_max or 20
            user:set_hp(math.min(hp + 4, hp_max))
            minetest.sound_play("default_eat_soft", {pos = user:get_pos(), gain = 1.0}, true)
            itemstack:take_item()
        end
        return itemstack
    end,
    
    on_dig = function(pos, node, digger)
        if digger then
            local hp = digger:get_hp()
            local hp_max = digger:get_properties().hp_max or 20
            digger:set_hp(math.min(hp + 4, hp_max))
            minetest.sound_play("default_eat_soft", {pos = pos, gain = 1.0}, true)
        end
        minetest.remove_node(pos)
    end,
})

-- Recipe: 
minetest.register_craft({
    output = "medieval_details:cheese_wheel",
    recipe = {
        {"flowers:mushroom_brown", "flowers:mushroom_red"}
    }
})

-------Wooden Crate---------

minetest.register_node("medieval_details:crate", {
    description = "Wooden Storage Crate",
    tiles = {"crate4.png"},
    groups = {choppy = 2, oddly_breakable_by_hand = 3, wood = 1},
    sounds = default.node_sound_wood_defaults(),
    paramtype2 = "facedir",
    is_ground_content = false,

    on_construct = function(pos)
        local meta = minetest.get_meta(pos)
        meta:set_string("formspec",
            "size[8,9]" ..
            "list[context;main;0,0;8,4;]" ..
            "list[current_player;main;0,5;8,4;]" ..
            "listring[context;main]" ..
            "listring[current_player;main]"
        )
        local inv = meta:get_inventory()
        inv:set_size("main", 32)
    end,

    on_right_click_twice = function(pos, node, clicker, itemstack, pointed_thing)
        local meta = minetest.get_meta(pos)
        minetest.show_formspec(
            clicker:get_player_name(),
            "medieval_details:crate_" .. minetest.pos_to_string(pos),
            meta:get_string("formspec")
        )
    end,

    can_dig = function(pos, player)
        local meta = minetest.get_meta(pos)
        local inv = meta:get_inventory()
        return inv:is_empty("main")
    end,

    allow_metadata_inventory_put = function(pos, listname, index, stack, player)
        return stack:get_count()
    end,

    allow_metadata_inventory_take = function(pos, listname, index, stack, player)
        return stack:get_count()
    end,

    allow_metadata_inventory_move = function(pos, from_list, from_index, to_list, to_index, count, player)
        return count
    end,
})

minetest.register_craft({
    output = "medieval_details:crate 2",
    recipe = {
        {"default:wood", "default:wood", "default:wood"},
        {"default:wood", "default:stick", "default:wood"},
        {"default:wood", "default:wood", "default:wood"}
    }
})

-- Wooden Cutting Board
minetest.register_node("medieval_details:cutting_board", {
    description = "Wooden Cutting Board",
    drawtype = "nodebox",
    tiles = {"default_wood.png^[multiply:#c49a70"},
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 2, oddly_breakable_by_hand = 2},
    sounds = default.node_sound_wood_defaults(),

    node_box = {
        type = "fixed",
        fixed = {

            {-0.5000, -0.5000, -0.3125,
              0.3125, -0.4375, 0.3125},


            {0.3125, -0.5000, -0.15625,
             0.3750, -0.4375, 0.15625},


            {0.3750, -0.5000, -0.109375,
             0.5000, -0.4375, 0.109375},
        }
    },

    selection_box = {
        type = "fixed",
        fixed = {
            {-0.5000, -0.5000, -0.3125,
              0.5000, -0.4375, 0.3125},
        }
    }
})

-- Cutting Board Recipe
minetest.register_craft({
    output = "medieval_details:cutting_board",
    recipe = {
        {"group:stick", "group:wood"},
    }
})


