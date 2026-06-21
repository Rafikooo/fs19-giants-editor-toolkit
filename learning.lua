-- Author:Rafik
-- Name:learning
-- Description:
-- Icon:
-- Hide: no
print("--- Debug line ---")
--print(getChildAt(getRootNode(), 0))

--[[function shiftObject( mOffset )
    if (getNumSelected() == 0) then
        print("Select one or more objects");
        return nil;
    end;

    for i = 0, getNumSelected() - 1 do
        print(getSelection(i));
        mSelected = getSelection(i);
        mPosX, mPosY, mPosZ = getTranslation(mSelected);
        setTranslation(mSelected, mPosX, mPosY + mOffset, mPosZ)
    end;

end;]]--

--shiftObject(-3.14);

