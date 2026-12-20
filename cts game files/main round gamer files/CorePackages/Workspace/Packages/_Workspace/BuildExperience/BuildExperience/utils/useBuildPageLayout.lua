-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useBuildPageLayout
-- Decompile time: 1.85 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local AppNavBar = require(Parent.AppNavBar)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector
local useNavBarPlacement = AppNavBar.useNavBarPlacement

return function() -- Line: 19; upvalues: useTokens (val), useNavBarPlacement (val), useSelector (val), AppNavBar (val)
    local v1 = useTokens()
    local v2 = useNavBarPlacement()
    local v3 = useSelector(function(a1) -- Line: 22
        return a1.TabBarVisible
    end)
    local v4 = {tokens = v1, topBarHeight = 56 * v1.Config.UI.Scale}
    local v5 = false

    if v2 == AppNavBar.Placement.Bottom then
        v5 = v3 ~= false
    end

    v4.shouldIncludeBottomBar = v5

    return v4
end