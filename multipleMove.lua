-- Author:Rafik
-- Name:multipleMove
-- Description: Moves few objects at the time
-- Icon:
-- Hide: no

source("editorUtils.lua")

function moveMultipleObjects()
    
    if(getNumSelected() < 2) then
        g_objTable = {}
        g_objTableDim = {}
        return nil
    else
        g_x, g_y, g_z = getWorldTranslation(getSelection(0))
    end
    if(table.getn(g_objTable) ~= getNumSelected()) then
        g_objTable = EditorUtils.getSelectionTable();
        for i = 0, getNumSelected() - 1, 1 do
            local x, y, z = getWorldTranslation(getSelection(i))
            table.insert(xTab, x)
            table.insert(yTab, y)
            table.insert(zTab, z)
        end
    end
    
    

end


if g_autoAlignDrawCallback ~= nil then
    removeDrawListener(g_autoAlignDrawCallback)
    g_autoAlignDrawCallback = nil
    g_objTable = nil
    print("Listener started")
else
    print("Listener stopped")
    g_objTable = {}
    g_autoAlignDrawCallback = addDrawListener("moveMultipleObjects");
end