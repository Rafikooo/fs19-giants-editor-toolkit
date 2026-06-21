-- Author:Rafik
-- Name:autoAlignTrain
-- Description:
-- Icon:
-- Hide: no


source("editorUtils.lua");

function round(number)
    return string.format( "%0.2f", number)
end

function align(mS, mE)
    parent = getParent(mS);
    local sx, sy, sz = getTranslation(mS);
    local mScaleX, mScaleY, mScaleZ = getScale(mS);
    local ex, ey, ez = getWorldTranslation(mE);
    local endX, endY, endZ = worldToLocal(parent, ex, ey, ez)
    local mDirX = endX - sx
    local mDirY = endY - sy
    local mDirZ = endZ - sz
    setDirection(mS, mDirX, mDirY, mDirZ, 0, 1, 0)
    local needed_length = math.sqrt(math.pow(mDirX, 2) + math.pow(mDirY, 2) + math.pow(mDirZ, 2));
    local _, _, _, _, _, maxz = EditorUtils.getBBoxLocal(mS)
    local current_length = maxz * mScaleZ
    local ratio = needed_length / current_length
    setScale(mS, mScaleX, mScaleY, mScaleZ * ratio)
end

function polesWalk()
    local closedCircuit = false
    mRoot = g_TransformID
    local numChildren = getNumOfChildren(mRoot)
    print("Poles count: " .. numChildren)
    -- walk through each pole
    for i=0, numChildren-2 do
        sId = getChildAt(mRoot, i)
        eId = getChildAt(mRoot, i+1)
        for j=1, 2 do
            s = getChildAt(sId, j)
            e = getChildAt(eId, j)
            align(s, e)
        end

    end
    if(closedCircuit == true) then
        sId = getChildAt(mRoot, numChildren-1)
        eId = getChildAt(mRoot, 0)
        for j=1, 2 do
            s = getChildAt(sId, j)
            e = getChildAt(eId, j)
            align(s, e)
        end
    end
end

function getTransformIdByName(mName)
    local mSceneID = getChildAt(getRootNode(), 0);
    local mRootID = 0;
    for i = 0, getNumOfChildren(mSceneID) - 1 do
        local mID = getChildAt(mSceneID, i);
        if (getName(mID) == mName) then
            return mID
        end;
    end;
    print("Error: No transform called " .. mName)
    return nil
end

print("AutoAlignTrain v0.9")

if g_autoAlignDrawCallback ~= nil then
    removeDrawListener(g_autoAlignDrawCallback);
    g_autoAlignDrawCallback = nil
    g_TransformID = nil
else
    local node = getSelection(0)
    if node == 0 then
        print("Error: Please select FieldDefinition defintions root!")
        return
    end
    g_TransformID = node
    polesWalk()
    g_autoAlignDrawCallback = addDrawListener("polesWalk");
end