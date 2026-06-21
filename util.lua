-- Author:Rafik
-- Name:util
-- Description:
-- Icon:
-- Hide: no

source("editorUtils.lua");
--Path
local pathFruitDensityGrle = "C:/Users/Rafik/Documents/My Games/FarmingSimulator2019/mods/FS19_Gorale/map/fruit_density.grle"
local pathFieldDimensions = "C:/Users/Rafik/Documents/My Games/FarmingSimulator2019/mods/FS19_Gorale/map/map_farmland.grle"

--Bits
local bitsFruitDensityGdm = 5
local bitsFruitDensityGrle = 8
local bitsFieldDimensionsGrle = 8

local bit_delete = 1

--Terrain
local terrain = getChild(getChildAt(getRootNode(), 0), "terrain")
local terrainSize = getTerrainSize(terrain)

--Load GRLE
local grle = createBitVectorMap("FruitDensity")
if not loadBitVectorMapFromFile(grle, pathFruitDensityGrle, bitsFruitDensityGrle) then
    print("Can't load file!")
    return;
end;

print("Ok")