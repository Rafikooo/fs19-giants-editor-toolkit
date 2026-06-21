-- Author:Rafik
-- Name:Custom DeleteFoliageLayerBySpline
-- Description:
-- Icon:
-- Hide: no



function deleteFoliageBySpline(mSideCount)
    if (getNumSelected() == 0) then
        print("Select one or more objects");
        return nil;
    end;

    local mSplineIDs = {};
    for i = 0, getNumSelected() - 1 do
        mID = getSelection( i );
        table.insert( mSplineIDs, mID );
    end;
    removeFoliage(mSplineIDs, mSideCount);

end;

function removeFoliage(mSplineIDs, mSideCount)

    local mSceneID = getChildAt(getRootNode(), 0);
    local mTerrainID = 0;

    for i = 0, getNumOfChildren(mSceneID) - 1 do
        local mID = getChildAt(mSceneID, i);
        if (getName(mID) == "terrain") then
            mTerrainID = mID;
            break;
        end;
    end;
    for _, mSplineID in pairs(mSplineIDs) do
        local mSplineLength = getSplineLength( mSplineID ) ;
        local mSplinePiece = 0.5; -- real size 0.5 meter
        local mSplinePiecePoint = mSplinePiece / mSplineLength ; -- relative size [0..1]

        local mSplinePos = 0.0;
        while mSplinePos <= 1.0 do
            -- get XYZ at position on spline
            local mPosX, mPosY, mPosZ = getSplinePosition( mSplineID, mSplinePos );
            -- directional vector at the point
            local mDirX, mDirY,   mDirZ   = worldDirectionToLocal( mSplineID, getSplineDirection ( mSplineID, mSplinePos) );
            local mVecDx, mVecDy, mVecDz = EditorUtils.crossProduct( mDirX, mDirY, mDirZ, 0, 1, 0);
            -- paint at the center

            --setTerrainFoliageAtWorldPos(mTerrainID, mLayerId, mPosX, mPosY, mPosZ, 128.0 );

            -- define side to side shift in meters
            for i = 1, mSideCount, 1 do
                local mNewPosX1 = mPosX + i * mVecDx;
                local mNewPosZ1 = mPosZ + i * mVecDz;
                local mNewPosX2 = mPosX  - i * mVecDx;
                local mNewPosZ2 = mPosZ  - i * mVecDz;
                -- paint at the center
                setFoliageAtWorldPos(mTerrainID, mLayerId, mNewPosX1, mPosY, mNewPosZ1, 128.0 );
                --setTerrainLayerAtWorldPos(mTerrainID, mLayerId, mNewPosX2, mPosY, mNewPosZ2, 128.0 );
                --FSDensityMapUtil.removeFieldArea(0, 0, 0, 0, 0, 0);
            end
            -- goto next point
            mSplinePos = mSplinePos + mSplinePiecePoint;
        end
    end;
end;

deleteFoliageBySpline(3);