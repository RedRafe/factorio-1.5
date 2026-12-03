require 'prototypes/resource'()
require 'prototypes/item'()
require 'prototypes/recipe'()
require 'prototypes/fluid'()
require 'prototypes/entity'()
require 'prototypes/technology'()
require 'prototypes/tiles'()

local barrel = data.raw.item['fluoroketone-cold-barrel']
if barrel then 
    barrel.default_import_location = nil
end

require 'resources/friendly-colors'
require 'resources/fusion-fuel'
require 'resources/loaders'
require 'resources/map-gen-presets'
require 'resources/mixed-ores'
require 'resources/quality-mining-drills'
require 'resources/quality-wagons'

require 'compatibility/aai-loaders'
require 'compatibility/se-space-trains'
require 'compatibility/spidertron-automation'
