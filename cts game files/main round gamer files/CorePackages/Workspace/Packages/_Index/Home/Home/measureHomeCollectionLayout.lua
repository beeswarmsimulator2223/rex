-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.measureHomeCollectionLayout
-- Decompile time: 0.77 ms

local Parent = script:FindFirstAncestor("Home").Parent
local CollectionViews = require(Parent.CollectionViews)
local buildSduiCollectionInfo = (require(Parent.SduiSharedUtilities)).buildSduiCollectionInfo
local FFlagSduiPreferredTextSizeLineBudgets = (require(Parent.SharedFlags)).FFlagSduiPreferredTextSizeLineBudgets
local u20 = UDim.new(1, 72)

return function()
    -- Line: 19
    -- upvalues: CollectionViews (val), buildSduiCollectionInfo (val), u20 (val)
    -- upvalues: FFlagSduiPreferredTextSizeLineBudgets (val)
    if not CollectionViews.getMainCollectionLayoutStore(false).getIsContainerMeasured(false) then
        return nil
    end

    return buildSduiCollectionInfo("Small", u20, if not FFlagSduiPreferredTextSizeLineBudgets then nil else 3)
end