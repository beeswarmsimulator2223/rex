-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.getSideSheetMenuPageWidth
-- Decompile time: 1.95 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Display = require(Parent.Display)
local Constants = require(InExperienceSideSheet.Common.Constants)
local FFlagKeepSideSheetOpenBesideMenu = (require(InExperienceSideSheet.Flags)).FFlagKeepSideSheetOpenBesideMenu

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: Constants (val), FFlagKeepSideSheetOpenBesideMenu (val), Display (val)
    -- types: a1: number, a2: number, a3: number
    local v1 = Constants.MenuScreenMargin * 2

    if FFlagKeepSideSheetOpenBesideMenu then
        local v2 = Display.GetDisplayStore(false).getDeviceSafePadding(false)
        v1 = (math.max(0, Constants.MenuScreenMargin - v2.left))
            + math.max(0, Constants.MenuScreenMargin - v2.right)
    end

    return a1 - a2 - v1 - a3
end