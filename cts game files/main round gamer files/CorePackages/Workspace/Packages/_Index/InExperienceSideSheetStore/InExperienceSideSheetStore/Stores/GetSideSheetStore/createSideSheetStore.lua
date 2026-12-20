-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.Stores.GetSideSheetStore.createSideSheetStore
-- Decompile time: 1.55 ms

local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local Parent = InExperienceSideSheetStore.Parent
local Signals = require(Parent.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)

require(InExperienceSideSheetStore.Types)

local function isSameClaimedWindowArea(a1, a2) -- Line: 23
    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.integrationId == a2.integrationId then
            v1 = false

            if a1.area.position == a2.area.position then
                v1 = a1.area.size == a2.area.size
            end
        end

        return v1
    end

    return a1 == a2
end

return function()
    -- Line: 30
    -- upvalues: Signals (val), isSameClaimedWindowArea (val), FFlagKeepSideSheetOpenBesideMenu (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, v3 = Signals.createSignal(nil, isSameClaimedWindowArea)

    return {
        getWindowShownBesideSideSheet = v1,
        setWindowShownBesideSideSheet = function(a1) -- Line: 38; upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), u4 (val)
            if FFlagKeepSideSheetOpenBesideMenu then
                u4(a1)
            end
        end,
        getClaimedWindowArea = v2,
        setClaimedWindowArea = v3,
    }
end