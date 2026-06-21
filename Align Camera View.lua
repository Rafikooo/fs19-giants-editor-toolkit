-- Author:Rafik
-- Name:Align Camera View
-- Description: Set camera view perpendicular to scene
-- Icon:
-- Hide: no

function setPerspRotation(mID)
    local mRotX, mRotY, mRotZ = getRotation(mID);
    local mDirX = 1.570796;
    local mDirZ = 0;
    local mInterval = 0.785398;
    if(mRotX > -mInterval and  mRotX < mInterval) then
        mRotX = mDirZ;
    else
        mRotX = 3.141593;
    end;
    if(mRotY < -mInterval) then
        mRotY = -mDirX;
    elseif(mRotY > -mInterval and mRotY < mInterval) then
        mRotY = mDirZ;
    else
        mRotY = mDirX;
    end;
    setRotation(mID, mRotX, mRotY, mRotZ);
end;

function findPersp()
    local mSceneID = getChildAt(getRootNode(), 0);
    local mPerspID = 0;
    for i = 0, getNumOfChildren(mSceneID) - 1 do
        local mID = getChildAt(mSceneID, i);
        if (getName(mID) == "persp") then
            mPerspID = mID;
            break;
        end;
    end;
    setPerspRotation(mPerspID);
end

findPersp();