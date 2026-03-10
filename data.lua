local base_packs = {
    {type = "tool", name = "automation-science-pack",   amount = 1},
    {type = "tool", name = "logistic-science-pack",     amount = 1},
    {type = "tool", name = "military-science-pack",     amount = 1},
    {type = "tool", name = "chemical-science-pack",     amount = 1},
    {type = "tool", name = "production-science-pack",   amount = 1},
    {type = "tool", name = "utility-science-pack",      amount = 1},
    {type = "tool", name = "space-science-pack",        amount = 1},
  }
  
  local vulc  = {type = "tool", name = "metallurgic-science-pack",     amount = 1}
  local fulg  = {type = "tool", name = "electromagnetic-science-pack",  amount = 1}
  local gleba = {type = "tool", name = "agricultural-science-pack",     amount = 1}
  local aquil = {type = "tool", name = "cryogenic-science-pack",        amount = 1}
  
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
      prerequisites = {"metallurgic-science-pack-1"},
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
      prerequisites = {"metallurgic-science-pack-1", "electromagnetic-science-pack-1"},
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
      prerequisites = {"metallurgic-science-pack-1", "electromagnetic-science-pack-1", "agricultural-science-pack-1"},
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
      prerequisites = {"metallurgic-science-pack-1", "electromagnetic-science-pack-1", "agricultural-science-pack-1", "cryogenic-science-pack-1"},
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
      prerequisites = {"metallurgic-science-pack-1", "electromagnetic-science-pack-1", "cryogenic-science-pack-1"},
      effects = {},
    },
  })