function genFluidWagons(inputs)
    -- Copy Fluid Wagons
    local item = table.deepcopy(data.raw["item-with-entity-data"][inputs.inputWagon])
    local recipe = table.deepcopy(data.raw.recipe[inputs.inputWagon])
    local entity = table.deepcopy(data.raw["fluid-wagon"][inputs.inputWagon])
    local tech = table.deepcopy(data.raw.technology["railway"])

    --Item
    if inputs.new then
        item.name = "jrdiver-fluid-power-wagon-" .. inputs.number
    end
    item.icon =
        "__5dim_trains__/graphics/icon/fluid-wagon/fluid-wagon-" .. inputs.number .. ".png"
    item.subgroup = inputs.subgroup
    item.order = inputs.order
    item.place_result = item.name

    --Recipe
    recipe.name = item.name
    recipe.icon = item.icon
    recipe.result = item.name
    recipe.icon_size = 64
    if inputs.new then
        recipe.enabled = false
    end
    recipe.ingredients = inputs.ingredients

    --Entity
    entity.name = item.name
    -- entity.next_upgrade = inputs.nextUpdate or nil
    entity.icon = item.icon
    entity.minable.result = item.name
    entity.max_speed = inputs.maxSpeed or 1.5
    entity.capacity = inputs.cargo or 25000
    entity.weight = inputs.weight or 2000
    entity.max_health = inputs.health or 1000
    entity.fast_replaceable_group = "fluid-wagon"

    data:extend({entity, recipe, item})

    -- Technology
    if inputs.tech then
        tech.name = "fluid-wagon-" .. inputs.tech.number
        tech.icon = item.icon
        tech.icon_size = 64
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
