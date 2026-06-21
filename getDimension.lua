-- Author:Rafik
-- Name:getDimension
-- Description: Get real dimension of an object
-- Icon:
-- Hide: no

source("editorUtils.lua");

function calcHypotenuse3D(x1, y1, z1, x2, y2, z2)
    return math.sqrt(math.pow(sx-dx, 2) + math.pow(sy-dy, 2) + math.pow(sz-dz, 2)
end

function getDimension(mObj)
    print("============== Set direction of line ==============");
    local sx, sy, sz = getWorldTranslation(mObj);
    local mScaleX, mScaleY, mScaleZ = getScale(mObj);
    -- local mRotX, mRotY, mRotZ = getRotation(mObj);
    local mLineEnd = getChildAt(mObj, 0);
    local mDestinationObj = getSelection(1);
    local dx, dy, dz = getWorldTranslation(mDestinationObj);
    local ex, ey, ez = getWorldTranslation(mLineEnd);
    -- Adjust length of the line
    local mDestinationDistance = math.sqrt(math.pow(sx-dx, 2) + math.pow(sy-dy, 2) + math.pow(sz-dz, 2));
    local mLineDistance = math.sqrt(math.pow(sx-ex, 2) + math.pow(sy-ey, 2) + math.pow(sz-ez, 2));
    local multiplier = mDestinationDistance/mLineDistance;
    setScale(mObj, mScaleX, mScaleY, mScaleZ * multiplier);
    print("Destination: " .. mDestinationDistance);
    print("Line: " .. mLineDistance * multiplier);
    -- Calc distance from objEndpoint to Destination
    local mIsosceleBaseDistance = math.sqrt(math.pow(ex-dx, 2) + math.pow(ey-dy, 2) + math.pow(ez-dz, 2));
    print("Isoscele: " .. mIsosceleBaseDistance);
    -- Adjust Z axix
    local yOffsetDistance = ey - dy;
    local zAngle = math.asin(yOffsetDistance/mIsosceleBaseDistance);
    -- Adjust Y axix
    local auxAngle = math.acos((mIsosceleBaseDistance*mIsosceleBaseDistance)/(2*mIsosceleBaseDistance*mDestinationDistance));
    print("auxAngle: " .. auxAngle);
    local yAngle = math.pi - (2 * auxAngle);
    print("yAngle: " .. yAngle);
    -- Move line
    rotateAboutLocalAxis(mObj, -zAngle, 0, 0, 1);
    rotateAboutLocalAxis(mObj, yAngle, 0, 1, 0);
    
    return nil;
    -- local a = mStartPosZ - mEndPosZ;
    -- local b = mStartPosX - mDestinationX;
    -- local c = math.sqrt(math.pow(a, 2) + math.pow(b, 2));
    -- print("Leg 1: " .. a);
    -- print("Leg 2: " .. b);
    -- print("Hypotenuse: " .. c);
    -- local mCos = a / c;
    -- local angle = math.acos(a / c);
    -- print("Cos: " .. mCos);
    -- print("Angle: " .. angle);
    -- rotateAboutLocalAxis(mObj, angle, 0, 1, 0);
    -- -- rotateAboutLocalAxis(mObj, math.pi/6, 1, 0, 0);
    -- -- setTranslation(mEndPoint, min_x, min_y, min_z);
    -- --  debug
    -- print("Bound box");
    -- print("Start point: " .. table.concat({mStartPosX, mStartPosY, mStartPosZ}, " ")) ;
    --print("End point: " .. table.concat({min_x, mEndPosY, mEndPosZ}, " " ));

    -- local mScaleX, mScaleY, mScaleZ = getScale(mObj);
    -- local mSizeX = (max_x - min_x) * mScaleX;
    -- local mSizeY = (max_x - min_x) * mScaleX;
    -- local mSizeZ = (max_x - min_x) * mScaleX;
    -- mSizeXRounded = string.format( "%0.2f", mSizeX);
    -- return mSizeX, mSizeY, mSizeZ, mSizeXRounded;
end



if(getNumSelected() < 2) then
    print("Select two objects");
    return nil;
end;
mObj = getSelection(0);
-- print(getQuaternion(mObj));
local x, y, z, xd = getDimension(mObj);
