function genCargoWagons(inputs)
    -- Copy Cargo Wagons
    local item = table.deepcopy(data.raw["item-with-entity-data"][inputs.inputWagon])
    local recipe = table.deepcopy(data.raw.recipe[inputs.inputWagon])
    local entity = table.deepcopy(data.raw[inputs.wagonType][inputs.inputWagon])
    local tech = table.deepcopy(data.raw.technology["railway"])

    --Item
    if inputs.new then
        item.name = inputs.wagonName .. "-" .. inputs.number
    end
    item.subgroup = inputs.subgroup
    item.order = inputs.order
    item.place_result = item.name

    --Recipe
    recipe.name = item.name
    recipe.results = {
        {type = "item", name = item.name, amount = 1}
    }
    if inputs.new then
        recipe.enabled = false
    end
    recipe.ingredients = inputs.ingredients

    --Entity
    entity.name = item.name
    -- entity.next_upgrade = inputs.nextUpdate or nil
    entity.minable.result = item.name
    if inputs.wagonType == "cargo-wagon" then
        entity.inventory_size = (entity.inventory_size or 40) + 20
        entity.quality_affects_inventory_size = true
    end    
    if inputs.wagonType == "fluid-wagon" then
        entity.capacity = inputs.cargo or 25000
    end
    entity.fast_replaceable_group = inputs.wagonType
    entity.equipment_grid = inputs.grid
    entity.max_health = inputs.health or 1000

    data:extend({entity, recipe, item})
    local techName = "jrdiver-power-wagon-" .. inputs.tech.number
    if technology_exists(techName) then
        local existingTech = data.raw.technology[techName]
        table.insert(existingTech.effects, {
            type = "unlock-recipe",
            recipe = item.name
        })
        if inputs.tech and inputs.tech.prerequisites then
            existingTech.prerequisites = existingTech.prerequisites or {}
            for _, prereq in ipairs(inputs.tech.prerequisites) do
                local found = false
                for _, existingPrereq in ipairs(existingTech.prerequisites) do
                    if existingPrereq == prereq then
                        found = true
                        break
                    end
                end
                if not found then
                    table.insert(existingTech.prerequisites, prereq)
                end
            end
        end
    else
        if inputs.tech then
            tech.name = "jrdiver-power-wagon-" .. inputs.tech.number
            tech.icon = item.icon
            tech.icons = item.icons
            tech.icon_size = item.icon_size or 64
            tech.icon_mipmaps = item.icon_mipmaps
            tech.unit.count = inputs.tech.count
            tech.unit.ingredients = inputs.tech.packs
            tech.prerequisites = inputs.tech.prerequisites
            tech.effects = {
                {
                    type = "unlock-recipe",
                    recipe = item.name
                }
            }
            data:extend({tech})
        end
    end
end

-- Function to check if technology exists
function technology_exists(name)
    return data.raw.technology[name] ~= nil
  end