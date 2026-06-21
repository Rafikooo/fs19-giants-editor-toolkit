-- Author:Rafik
-- Name:setTerrainByObject
-- Description:
-- Icon:
-- Hide: no

function setTerrainHeightByObject( mHeightOffset, mObj )
--[[
    setTerrainHeight by spline ( take x,y,z value from spline every 1 meter and set y value at x,z position on the terrain)
    Usage:

        - select spline(s)
--]]

    if (getNumSelected() == 0) then
        print("Select one or more objects");
        return nil;
    end;

    

    local mSceneID = getChildAt(getRootNode(), 0);
    local mTerrainID = 0;

    for i = 0, getNumOfChildren(mSceneID) - 1 do
        local mID = getChildAt(mSceneID, i);
        if (getName(mID) == "terrain") then
            mTerrainID = mID;
            break;
        end;
    end;

    if (mTerrainID == 0) then
        print("Error: Terrain node not found. Node needs to be named 'terrain'.");
        return nil;
    end;

    for i = 0, getNumSelected() - 1 do

        -- get XYZ at position on spline
        mSelected = getSelection(i);
        local mPosX, mPosY, mPosZ = getTranslation(mSelected);
        -- define height value
        local mHeight = mPosY + mHeightOffset;
        -- directional vector at the point
        local mDirX, mDirY,   mDirZ   = worldDirectionToLocal(mObj, 0.1, 0.1, 0.1)

        local mVecDx, mVecDy, mVecDz = EditorUtils.crossProduct( mDirX, mDirY, mDirZ, 0, 1, 0);
        -- set HEIGHT at the center
        setTerrainHeightAtWorldPos( mTerrainID, mPosX, mPosY, mPosZ, mHeight );
        -- define side to side shift in meters
         local mSideCount = 10;
         for i = 1, mSideCount, 1 do
            local mNewPosX1 = mPosX + i * mVecDx;
            local mNewPosY1 = mPosY + i * mVecDy;
            local mNewPosZ1 = mPosZ + i * mVecDz;
            local mNewPosX2 = mPosX  - i * mVecDx;
            local mNewPosY2 = mPosY  - i * mVecDy;
            local mNewPosZ2 = mPosZ  - i * mVecDz;
            -- set HEIGHT aon the left and right side from the center
            setTerrainHeightAtWorldPos( mTerrainID, mNewPosX1, mNewPosY1, mNewPosZ1, mHeight );
            setTerrainHeightAtWorldPos( mTerrainID, mNewPosX2, mNewPosY2, mNewPosZ2, mHeight );
        end
        
    end;
end

if (getNumSelected() == 0) then
    print("Select one or more objects");
    return nil;
end;
if(getNumSelection() > 1) then

setTerrainHeightByObject(0, getSelection(0));