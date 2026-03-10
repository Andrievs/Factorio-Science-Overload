
local base_packs = {
    {"automation-science-pack",  1},
    {"logistic-science-pack",    1},
    {"military-science-pack",    1},
    {"chemical-science-pack",    1},
    {"production-science-pack",  1},
    {"utility-science-pack",     1},
    {"space-science-pack",       1},
  }
  
  local vulc  = {"metallurgic-science-pack",    1}
  local fulg  = {"electromagnetic-science-pack", 1}
  local gleba = {"agricultural-science-pack",    1}
  local aquil = {"cryogenic-science-pack",       1}
  
  local function packs(...)
    local t = {}
    for _, p in ipairs(base_packs) do t[#t+1] = p end
    for _, p in ipairs({...}) do t[#t+1] = p end
    return t
  end
  
  local function unit(ingredients)
    return {
      count_formula = "2^(L-1)*1000",
      time = 60,
      ingredients = ingredients,
    }
  end
  
  data:extend({
    -- 1. Vulcanus only
    {
      type = "technology",
      name = "volcanic-vigour",
      icon = "__science-overload__/graphics/volcanic-vigour.png",
      icon_size = 64,
      max_level = "infinite",
      unit = unit(packs(vulc)),
      prerequisites = {"metallurgic-science-pack"},
      effects = {},
    },
  
    -- 2. Vulcanus + Fulgora
    {
      type = "technology",
      name = "galvanic-grit",
      icon = "__science-overload__/graphics/galvanic-grit.png",
      icon_size = 64,
      max_level = "infinite",
      unit = unit(packs(vulc, fulg)),
      prerequisites = {"metallurgic-science-pack", "electromagnetic-science-pack"},
      effects = {},
    },
  
    -- 3. Vulcanus + Fulgora + Gleba
    {
      type = "technology",
      name = "fermenting-fury",
      icon = "__science-overload__/graphics/fermenting-fury.png",
      icon_size = 64,
      max_level = "infinite",
      unit = unit(packs(vulc, fulg, gleba)),
      prerequisites = {"metallurgic-science-pack", "electromagnetic-science-pack", "agricultural-science-pack"},
      effects = {},
    },
  
    -- 4. Vulcanus + Fulgora + Gleba + Aquilo
    {
      type = "technology",
      name = "absolute-ambition",
      icon = "__science-overload__/graphics/absolute-ambition.png",
      icon_size = 64,
      max_level = "infinite",
      unit = unit(packs(vulc, fulg, gleba, aquil)),
      prerequisites = {"metallurgic-science-pack", "electromagnetic-science-pack", "agricultural-science-pack", "cryogenic-science-pack"},
      effects = {},
    },
  
    -- 5. Vulcanus + Fulgora + Aquilo (no Gleba)
    {
      type = "technology",
      name = "arctic-arc",
      icon = "__science-overload__/graphics/arctic-arc.png",
      icon_size = 64,
      max_level = "infinite",
      unit = unit(packs(vulc, fulg, aquil)),
      prerequisites = {"metallurgic-science-pack", "electromagnetic-science-pack", "cryogenic-science-pack"},
      effects = {},
    },
  })