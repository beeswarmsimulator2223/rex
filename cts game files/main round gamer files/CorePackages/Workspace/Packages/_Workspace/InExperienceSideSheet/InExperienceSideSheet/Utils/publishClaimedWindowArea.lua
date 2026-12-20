-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.publishClaimedWindowArea
-- Decompile time: 2.09 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Display = require(Parent.Display)
local Signals = require(Parent.Signals)
local GetSideSheetStore = require(Parent.InExperienceSideSheetStore.GetSideSheetStore)
local getSideSheetDrawerWidth = require(InExperienceSideSheet.Utils.getSideSheetDrawerWidth)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)

return function()
    -- Line: 15
    -- upvalues: GetSideSheetStore (val), Signals (val), getSideSheetVisibility (val), getSideSheetDrawerWidth (val)
    -- upvalues: Display (val), sideSheetBesideMenuPolicy (val)
    local u2 = GetSideSheetStore(false)
    local u6 = Signals.createEffect(function(a1)
        -- Line: 17
        -- upvalues: u2 (val), getSideSheetVisibility (upval), getSideSheetDrawerWidth (upval), Display (upval)
        -- upvalues: sideSheetBesideMenuPolicy (upval)
        local v1 = u2.getWindowShownBesideSideSheet(a1)

        if v1 == nil then
            u2.setClaimedWindowArea(nil)
            return
        end

        getSideSheetVisibility(a1)
        getSideSheetDrawerWidth(a1)

        local v2 = Display.GetDisplayStore(a1)
        v2.getViewportSize(a1)
        v2.getDeviceSafePadding(a1)

        local v3 = sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea()
        u2.setClaimedWindowArea(
            if not v3 then nil else {integrationId = v1, area = v3}
        )
    end)

    return function() -- Line: 35; upvalues: u6 (val), u2 (val)
        u6()
        u2.setClaimedWindowArea(nil)
    end
end