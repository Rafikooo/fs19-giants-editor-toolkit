-- Author:Rafik
-- Name:Spline helper
-- Description: Copy pattern spline and prepare it directly to use
-- Icon:
-- Hide: no

source("editorUtils.lua");

function findObj(name, mParentID)
    local mPatternNode = 0;
    for i = 0, getNumOfChildren(mParentID) - 1 do
        mID = getChildAt(mParentID, i);
        if (getName(mID) == name) then
            mPatternNode = mID;
            break;
        end;
    end;
    if(mPatternNode == 0) then
        print("Error: Pattern node not found. Node needs to be named 'pattern'.");
        return nil;
    end;
    return mPatternNode;
end;

function splineHelper()
    print("===== SplineHelper =====");
    local mSceneID = getChildAt(getRootNode(), 0);
    local mPatterns = findObj("pattern", mSceneID);
    local mTerrain = findObj("terrain", mSceneID);
    local mAux = findObj("auxiliary", mSceneID);
    local mCamera = findObj("persp", mSceneID);
    local mPatternSpline = findObj("pattern_spline", mPatterns);
    if (mPatterns == 0 or mAux == 0 or mPatternSpline == 0 or mCamera == 0 or mTerrain == 0) then
        print("Error: Obj nodes not found");
        return nil;
    end;
    local mSpline = clone(mPatternSpline, true, false, false);
    link(mAux, mSpline);
    local mCamX, mCamY, mCamZ = getTranslation(mCamera);
    local mY = getTerrainHeightAtWorldPos(mTerrain, mCamX, mCamY, mCamZ);
    setTranslation(mSpline, mCamX, mY, mCamZ);
    setTranslation(mCamera, mCamX, mY, mCamZ);
    clearSelection();
    addSelection(mSpline);
    aimCamera(mCamera, mCamX, mY, mCamZ, 3, 0, 0);
    local mCVX, mCVY, mCVZ = getSplineCV(mSpline, 0);
    print("Done. Now select any spline's CV and run script again.");
end;

function splineHelperMove()
    local mSpline = getSelection(0);
    if(getName(mSpline) ~= "pattern_spline") then
        splineHelper();
    end;
    setTranslation(mSpline, 0, 0, 0);
    setName(mSpline, "spline");
    print("Use directly interactive placement to move CV to camera position.");
end;

if (getNumSelected() == 0) then
    splineHelper();
else
    splineHelperMove();
end;
