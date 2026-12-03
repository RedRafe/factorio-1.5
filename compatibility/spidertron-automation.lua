-- source: https://mods.factorio.com/mod/Constructron-Continued

if not mods['Constructron-Continued'] then
    return
end

table.insert(data.raw['technology']['spidertron'].effects, {
    type = 'unlock-recipe',
    recipe = 'service_station',
})

table.insert(data.raw['technology']['spidertron'].effects, {
    type = 'unlock-recipe',
    recipe = 'constructron',
})
