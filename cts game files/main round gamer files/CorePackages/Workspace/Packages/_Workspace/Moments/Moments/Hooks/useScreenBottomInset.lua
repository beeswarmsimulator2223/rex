-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useScreenBottomInset
-- Decompile time: 1.48 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local AppNavBar = require(Parent.AppNavBar)
local AppSystemBar = require(Parent.AppSystemBar)
local FFlagMomentsFeedAboveNavBar = require(Moments.Flags.FFlagMomentsFeedAboveNavBar)
local useNavBarSize = AppNavBar.useNavBarSize
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local Placement = AppNavBar.Placement

return function()
    -- Line: 37
    -- upvalues: useNavBarPlacement (val), useNavBarSize (val), FFlagMomentsFeedAboveNavBar (val), AppSystemBar (val)
    -- upvalues: Placement (val)
    local v1 = useNavBarPlacement()
    local v2 = useNavBarSize()
    local BOTTOM_BAR_SIZE = if not FFlagMomentsFeedAboveNavBar then
        v2
    else
        AppSystemBar.Constants.BOTTOM_BAR_SIZE

    if v1 == Placement.Bottom then
        return BOTTOM_BAR_SIZE
    end

    return 0
end