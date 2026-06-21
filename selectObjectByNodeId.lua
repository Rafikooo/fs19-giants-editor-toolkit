-- Author:Rafik
-- Name:selectObjectByNodeId
-- Description:
-- Icon:
-- Hide: no

function selectObjectByNodeId(id)
    addSelection(id)

end

id = 33808;
if(id > 100000) then
    return nil
end
-- id = createXMLFile("adrian", "myCustomFilename", "root")
-- print(saveXMLFile(id))
print(netGetTime())

-- selectObjectByNodeId(id)