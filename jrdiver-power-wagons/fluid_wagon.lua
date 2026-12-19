require("lib.generate-wagon")

local sciencePackCount = 100
local maxHealth = 1500
local healthPerLevel = 250
local wagonType = "fluid-wagon"
local wagonName = "jrdiver-power-wagon-fluid"
local maxCargo = 30000

-- Power Wagon 01
genCargoWagons {
    number = "01",
    wagonType = wagonType,
    wagonName = wagonName,
    subgroup = "trains-power-fluid-wagons",
    new = true,
    order = "a",
    health = maxHealth,
    ingredients = {
      {type = "item", name = "power-armor", amount = 1},
      {type = "item", name = "fluid-wagon", amount = 1},
      {type = "item", name = "processing-unit", amount = 5},
      {type = "item", name = "copper-cable", amount = 40},
      {type = "item", name = "steel-plate", amount = 40}
  },
    tech = {
      number = 1,
      count = sciencePackCount * 1,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1}
      },
      prerequisites = {
          "railway",
          "power-armor"
      }
  },
    inputWagon = "fluid-wagon",
    grid = "medium-equipment-grid",
    cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 02
genCargoWagons {
  number = "02",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "b",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-01", amount = 1},
    {type = "item", name = "processing-unit", amount = 50},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "steel-plate", amount = 40}
},
  tech = {
      number = 2,
      count = sciencePackCount * 2,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1}
      },
      prerequisites = {
          "5d-fluid-wagon-2",
          "power-armor-mk2",
          "jrdiver-power-wagon-1"
      }
  },
  inputWagon = "5d-fluid-wagon-02",
  grid = "large-equipment-grid",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 03
genCargoWagons {
  number = "03",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "c",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-02", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "steel-plate", amount = 40},
  },
  tech = {
      number = 3,
      count = sciencePackCount * 3,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1},
          {"production-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-3",
        "5d-power-armor-1",
        "jrdiver-power-wagon-2"
    }
  },
  inputWagon = "5d-fluid-wagon-03",
  grid = "5d-grid-power-armor-03",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 04
genCargoWagons {
  number = "04",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "d",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-03", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "steel-plate", amount = 40},
  },
  tech = {
      number = 4,
      count = sciencePackCount * 4,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1},
          {"production-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-4",
        "5d-power-armor-2",
        "jrdiver-power-wagon-3"
    }
  },
  inputWagon = "5d-fluid-wagon-04",
  grid = "5d-grid-power-armor-04",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 05
genCargoWagons {
  number = "05",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "e",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-04", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "steel-plate", amount = 40}
  },
  tech = {
      number = 5,
      count = sciencePackCount * 5,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1},
          {"production-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-5",
        "5d-power-armor-3",
        "jrdiver-power-wagon-4"
    }
  },
  inputWagon = "5d-fluid-wagon-05",
  grid = "5d-grid-power-armor-05",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 06
genCargoWagons {
  number = "06",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "f",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-05", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "low-density-structure", amount = 5},
    {type = "item", name = "steel-plate", amount = 20}
  },
  tech = {
      number = 6,
      count = sciencePackCount * 6,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1},
          {"production-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-6",
        "5d-power-armor-4",
        "jrdiver-power-wagon-5"
    }
  },
  inputWagon = "5d-fluid-wagon-06",
  grid = "5d-grid-power-armor-06",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 07
genCargoWagons {
  number = "07",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "g",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-06", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "low-density-structure", amount = 5},
    {type = "item", name = "steel-plate", amount = 20}
  },
  tech = {
      number = 7,
      count = sciencePackCount * 7,
      packs = {
          {"automation-science-pack", 1},
          {"logistic-science-pack", 1},
          {"chemical-science-pack", 1},
          {"production-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-7",
        "5d-power-armor-5",
        "jrdiver-power-wagon-6"
    }
  },
  inputWagon = "5d-fluid-wagon-07",
  grid = "5d-grid-power-armor-07",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 08
genCargoWagons {
  number = "08",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "h",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-07", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "low-density-structure", amount = 5},
    {type = "item", name = "steel-plate", amount = 20}
  },
  tech = {
      number = 8,
      count = sciencePackCount * 8,
      packs = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1},
        {"utility-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-8",
        "5d-power-armor-6",
        "jrdiver-power-wagon-7"
    }
  },
  inputWagon = "5d-fluid-wagon-08",
  grid = "5d-grid-power-armor-08",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 09
genCargoWagons {
  number = "09",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "i",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-08", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "low-density-structure", amount = 5},
    {type = "item", name = "steel-plate", amount = 20}
  },
  tech = {
      number = 9,
      count = sciencePackCount * 9,
      packs = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1},
        {"utility-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-9",
        "5d-power-armor-7",
        "jrdiver-power-wagon-8"
    }
  },
  inputWagon = "5d-fluid-wagon-09",
  grid = "5d-grid-power-armor-09",
  cargo = maxCargo
}

maxHealth= maxHealth + healthPerLevel
maxCargo = maxCargo + 25000

-- Power Wagon 10
genCargoWagons {
  number = "10",
  wagonType = wagonType,
  wagonName = wagonName,
  subgroup = "trains-power-fluid-wagons",
  new = true,
  order = "j",
  health = maxHealth,
  ingredients = {
    {type = "item", name = "jrdiver-power-wagon-fluid-09", amount = 1},
    {type = "item", name = "processing-unit", amount = 5},
    {type = "item", name = "copper-cable", amount = 40},
    {type = "item", name = "low-density-structure", amount = 5},
    {type = "item", name = "steel-plate", amount = 20}
  },
  tech = {
      number = 10,
      count = sciencePackCount * 10,
      packs = {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"production-science-pack", 1},
        {"utility-science-pack", 1}
      },
      prerequisites = {
        "5d-fluid-wagon-10",
        "5d-power-armor-8",
        "jrdiver-power-wagon-9"
    }
  },
  inputWagon = "5d-fluid-wagon-10",
  grid = "5d-grid-power-armor-10",
  cargo = maxCargo
}