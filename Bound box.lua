-- Author:Rafik
-- Name:Bound box
-- Description: Get
-- Icon:
-- Hide: no
source("editorUtils.lua");

function getObjectSize(mObj)
    local mRotX, mRotY, mRotZ = getRotation(mObj);
    setRotation(mObj, 0, 0, 0);
    local min_x, min_y, min_z, max_x, max_y, max_z = EditorUtils.getBBoxWorld(mObj);
    setRotation(mObj, mRotX, mRotY, mRotZ);
    local mScaleX, mScaleY, mScaleZ = getScale(mObj);
    local sName = getName(mObj);
    local x = (max_x - min_x) * mScaleX;
    local y = (max_y - min_y) * mScaleY;
    local z = (max_z - min_z) * mScaleZ;
    print("Size of " .. sName .. ': ' .. table.concat( {x, y, z}, " "));
    return x, y, z;
end;

parent = getSelection(0);
mScene = getChildAt(getRootNode(), 0);
--getObjectSize(mObj);
new = createTransformGroup("spline");
link(mScene, new);