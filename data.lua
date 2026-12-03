local prototypes = require 'prototypes.config'

--- Remove SA prototypes
for k, list in pairs(prototypes) do
    for _, name in pairs(list) do
        if not data.raw[k] then error(k) end
        data.raw[k][name] = nil
    end
end

--- Remove simulations
local mms = data.raw['utility-constants']['default'].main_menu_simulations

-- ==================================================================== Base
--mms.nauvis_solar_power_construction = nil
--mms.nauvis_lab = nil
--mms.nauvis_burner_city = nil
--mms.nauvis_mining_defense = nil
--mms.nauvis_forest_fire = nil
--mms.nauvis_oil_pumpjacks = nil
--mms.nauvis_early_smelting = nil
--mms.nauvis_train_station = nil
--mms.nauvis_logistic_robots = nil
--mms.nauvis_nuclear_power = nil
--mms.nauvis_biter_base_spidertron = nil
--mms.nauvis_biter_base_artillery = nil
--mms.nauvis_biter_base_laser_defense = nil
--mms.nauvis_biter_base_player_attack = nil
--mms.nauvis_biter_base_steamrolled = nil
--mms.nauvis_chase_player = nil
--mms.nauvis_big_defense = nil
--mms.nauvis_brutal_defeat = nil
--mms.nauvis_spider_ponds = nil
--mms.nauvis_uranium_processing = nil
--mms.nauvis_oil_refinery = nil
--mms.nauvis_train_junction = nil
--mms.nauvis_artillery = nil

-- ==================================================================== Space Age
mms.aquilo_send_help = nil
mms.aquilo_starter = nil
mms.fulgora_city_crossing = nil
mms.fulgora_nightfall = nil
mms.fulgora_race = nil
mms.fulgora_recycling_hell = nil
mms.gleba_agri_towers = nil
mms.gleba_egg_escape = nil
mms.gleba_farm_attack = nil
mms.gleba_grotto = nil
mms.gleba_pentapod_ponds = nil
mms.nauvis_biolab = nil
mms.nauvis_bus = nil
mms.nauvis_power_up = nil
mms.nauvis_rocket_factory = nil
mms.nauvis_tank_building = nil
mms.platform_messy_nuclear = nil
mms.platform_moving = nil
mms.platform_science = nil
mms.vulcanus_crossing = nil
mms.vulcanus_lava_forge = nil
mms.vulcanus_punishment = nil
mms.vulcanus_sulfur_drop = nil

-- ==================================================================== Elevated Rails
--mms.nauvis_ship_rails = nil
--mms.nauvis_river_bridge = nil
--mms.nauvis_t_section = nil

--- Remove sounds
for _, planet in pairs({ 'aquilo', 'fulgora', 'gleba', 'vulcanus' }) do
    for name, sound in pairs(data.raw['ambient-sound']) do
        for i, s_planet in pairs(sound.planets or {}) do
            if s_planet == planet then
                data.raw['ambient-sound'][name] = nil
            end
        end
    end
end

--- Remove segments
for name, _ in pairs(data.raw.segment) do
    data.raw.segment[name] = nil
end

require 'prototypes/resource'()
require 'prototypes/item'()
require 'prototypes/recipe'()
require 'prototypes/fluid'()
require 'prototypes/entity'()
require 'prototypes/technology'()
require 'prototypes/tiles'()
