-- Author: Rafik
-- Name: Set Foliage Layer By Spline
-- Description:
-- Icon:
-- Hide: no


source("editorUtils.lua")

--VARIABLES--
--Path
-- local pathFruitDensityGrle = "C:/Users/Rafik/Documents/My Games/FarmingSimulator2019/mods/FS19_Gorale/map/fruitDensity.grle"
-- local pathFieldDimensions = "C:/Users/Rafik/Documents/My Games/FarmingSimulator2019/mods/FS19_Gorale/map/fieldDimensions.grle";

--Bits
local bitsFruitDensityGdm = 5
-- local bitsFruitDensityGrle = 8
-- local bitsFieldDimensionsGrle = 8

--Additionals
-- local doPaintLayer = true
local paintGrassId = 71
local paintWaldId = 76
local paintGrassDecoId = 71

--CONSTANTS--
-- decoFoliage State 1: 1
-- decoFoliage State 2: 2
-- decoFoliage State 3: 3
-- decoFoliage State 4: 4
-- decoFoliage State 5: 5
-- decoFoliage State 6: 6
-- decoFoliage State 7: 7
-- decoFoliage State 8: 8
-- decoFoliage State 9: 9
-- decoFoliage State 10: 10
-- decoFoliage State 11: 11
-- bush01 State 1: 12
-- bush01 State 2: 13
-- bush01 State 3: 14
-- bush01 State 4: 15
-- grass State 1: 16
-- grass State 2: 17
-- grass State 3: 18
-- grass State 4: 19
-- grass State 5: 20


local bit_grass_state = 19 -- one value - will be set always!

local bit_grass_states = {13, 5, 6, 15}
local bit_grass_factor = 500000

local bit_wald_states = {13, 2, 12, 15, 10,}
local bit_wald_factor = 700000

local bit_grassDeco_states = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 19}
local bit_grassDeco_factor = 50000000

local maxFactor = 10000000

--Texture Layer
--local enableLayerPaint = true
--local layer_grass = 
--local layer_wald = 

-------------------
--NO CHANGES HERE--
-------------------

local bit_grass = 1
local bit_wald = 2
local bit_grassDeco = 3


--Terrain
local terrain = getChild(getChildAt(getRootNode(), 0), "terrain")
local terrainSize = getTerrainSize(terrain)

--Load GRLE
-- local grle = createBitVectorMap("FruitDensity")
-- if not loadBitVectorMapFromFile(grle, pathFruitDensityGrle, bitsFruitDensityGrle) then
--     print("Can't load file!")
--     return;
-- end;


--Load GDM
local id_grass = getTerrainDetailByName(terrain, "grass")
local id_decoFoliage = getTerrainDetailByName(terrain, "decoFoliage")
local id_bush = getTerrainDetailByName(terrain, "bush01")

local modifier_grass = DensityMapModifier:new(id_decoFoliage, 0, bitsFruitDensityGdm)
-- local modifier_decoFoliage = DensityMapModifier:new(id_decoFoliage, 0, bitsFruitDensityGdm)
-- local modifier_bush = DensityMapModifier:new(id_bush, 0, bitsFruitDensityGdm)


--Function from Seasonsmod - Create a random parallelogram
function createRandomParallelogram(size, randomSize)
    local height = size
    local width = size
    if randomSize then
        height = math.abs(2 * math.random() - 1) * size
        size = math.abs(2 * math.random() - 1) * size
    end
    local startWorldX = (2 * math.random() - 1) * terrainSize / 2       
    local startWorldZ = (2 * math.random() - 1) * terrainSize / 2
    local widthWorldX = startWorldX + width +  (2 * math.random() - 1) * size
    local widthWorldZ = startWorldZ + (2 * math.random() - 1) * size
    local heightWorldX = startWorldX + (2 * math.random() - 1) * size
    local heightWorldZ = startWorldZ + height + (2 * math.random() - 1) * size
    return startWorldX, startWorldZ, widthWorldX, widthWorldZ, heightWorldX, heightWorldZ
end

-- Set value on the correct layer
function setValue(value, sx, sz, wx, wz, hx, hz)
    print(terrainSize)
    print(sx)
    if value <= 11 then  
        modifier_decoFoliage:setParallelogramUVCoords(sx / terrainSize + 0.5, sz / terrainSize + 0.5, wx / terrainSize + 0.5, wz / terrainSize + 0.5, hx / terrainSize + 0.5, hz / terrainSize + 0.5, "ppp")
        modifier_decoFoliage:executeSet(value)
    elseif value > 11 and value <= 15 then
        modifier_bush:setParallelogramUVCoords(sx / terrainSize + 0.5, sz / terrainSize + 0.5, wx / terrainSize + 0.5, wz / terrainSize + 0.5, hx / terrainSize + 0.5, hz / terrainSize + 0.5, "ppp")
        modifier_bush:executeSet(value - 11)  
    elseif value > 15 and value <= 20 then
        modifier_grass:setParallelogramUVCoords(sx / terrainSize + 0.5, sz / terrainSize + 0.5, wx / terrainSize + 0.5, wz / terrainSize + 0.5, hx / terrainSize + 0.5, hz / terrainSize + 0.5, "ppp")
        -- modifier_grass:setParallelogramUVCoords(sx, sz, wx, wz, hx, hz, "ppp")
        modifier_grass:executeSet(value - 14) 
    end
end

if(getNumSelected() < 1) then
    print("Error - select spline")
    return nil;
end

local mSplineID = getSelection(0)
local mSplineLength = getSplineLength( mSplineID ) ;
local mSplinePiece = 0.5; -- real size 1 meter
local mSplinePiecePoint = mSplinePiece / mSplineLength ; -- relative size [0..1]

local mSplinePos = 0.0;

-- while mSplinePos <= 1.0 do
    -- get XYZ at position on spline
    local mPosX, _, mPosZ = getSplinePosition( mSplineID, mSplinePos );
    -- directional vector at the point
    -- local mDirX, mDirY,   mDirZ   = worldDirectionToLocal( mSplineID, getSplineDirection ( mSplineID, mSplinePos) );
    -- local mVecDx, mVecDy, mVecDz = EditorUtils.crossProduct( mDirX, mDirY, mDirZ, 0, 1, 0);
    -- set HEIGHT at the center
    -- setTerrainHeightAtWorldPos( mTerrainID, mPosX, mPosY, mPosZ, mHeight );
    local sx, sz, wx, wz, hx, hz = createRandomParallelogram(10, true)
    setValue(bit_grass_state, mPosX, mPosZ, wx, wz, hx, hz)
    -- goto next point
    mSplinePos = mSplinePos + mSplinePiecePoint;
-- end

-- setValue(bit_grass_state, i, j, i+1, j, i, j+1)