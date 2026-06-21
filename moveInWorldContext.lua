-- Author:Rafik
-- Name:moveInWorldContext
-- Description:
-- Icon:
-- Hide: no

function moveInWorldContext()
    local object_to_move_into = getSelection(0)
    local moved_object = getSelection(1)

    local x1, y1, z1 = getWorldTranslation(object_to_move_into)
    local x2, y2, z2 = getWorldTranslation(moved_object)
    setWorldTranslation(moved_object, x1, y1, z1)
    clearSelection()
    addSelection(object_to_move_into)
end;

if(getNumSelected() < 2) then
    print("Select two objects")
    return nil
end
moveInWorldContext()