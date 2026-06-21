-- Author:Rafik
-- Name:SetObjectsName
-- Description:
-- Icon:
-- Hide: no

mCount = getNumSelected();
name = getName(getSelection(mCount - 1))
print("Selected count: " .. mCount)
for i = 0, mCount - 2 do
    setName(getSelection(i), name)
end