-- Author:Rafik
-- Name:getSplineParameters
-- Description: For debug purposes. Get spline info
-- Icon:
-- Hide: no

function printFormat(x, y, z)
    return table.concat( {string.format("%.3f", x), string.format( "%.3f", y), string.format( "%.3f",z)}, " ")
end;

function  getSplineParameters()
    if(getNumSelected() ~= 1) then
        print("Error: Select one spline object");
        return nil;
    end
    print("===== Spline info =====");
    local node = getSelection(0);
    local startX, startY, startZ = getSplineCV(node, 0);
    local endX, endY, endZ = getSplineCV(node, 1);
    local mDirX, mDirY, mDirZ = getSplineDirection(node, 0.5);
    local mLocalDirX, mLocalDirY, mLocalDirZ = worldDirectionToLocal(node, getSplineDirection(node, 0.5));
    local mVecDx, mVecDy, mVecDz = EditorUtils.crossProduct( mDirX, mDirY, mDirZ, 0, 1, 0);
    local len = getSplineLength(node);
    local numCV = getSplineNumOfCV(node);
    local orientation = getSplineOrientation(node, 0, 0, 0, 0);
    local mPosX, mPosY, mPosZ = getSplinePosition(node, 0);
    print("StartCV: " .. printFormat(startX, startY, startZ));
    print("EndCV: " .. printFormat(endX, endY, endZ));
    print("World direction: " .. printFormat(mDirX, mDirY, mDirZ));
    print("Local direction: " .. printFormat(mLocalDirX, mLocalDirY, mLocalDirZ));
    print("Cross product: " .. printFormat(mVecDx, mVecDy, mVecDz));
    print("Length: " .. len);
    print("Number of CV: " .. numCV);
    print("Orientation: " .. orientation);
    print("Position: " .. printFormat(mPosX, mPosY, mPosZ));   
end;

getSplineParameters();