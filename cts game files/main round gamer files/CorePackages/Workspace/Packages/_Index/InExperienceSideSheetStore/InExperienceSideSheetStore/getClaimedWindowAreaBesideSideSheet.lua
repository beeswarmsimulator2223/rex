-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet
-- Decompile time: 0.75 ms

local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local Parent = InExperienceSideSheetStore.Parent

require(Parent.Signals)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
require(InExperienceSideSheetStore.Types)

return function(a1, a2) -- Line: 13; upvalues: GetSideSheetStore (val); types: a1: string
    local v1 = GetSideSheetStore(false)

    if v1.getWindowShownBesideSideSheet(a2) ~= a1 then
        return nil
    end

    local v2 = v1.getClaimedWindowArea(a2)

    if v2 ~= nil and v2.integrationId == a1 then
        return v2.area
    end

    return nil
end