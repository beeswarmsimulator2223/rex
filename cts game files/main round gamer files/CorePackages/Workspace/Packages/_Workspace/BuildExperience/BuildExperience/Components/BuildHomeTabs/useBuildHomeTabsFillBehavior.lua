-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildHomeTabs.useBuildHomeTabsFillBehavior
-- Decompile time: 1.96 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local RoactUtils = require(Parent.RoactUtils)
local FillBehavior = Foundation.Enums.FillBehavior
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function selectFormFactor(a1) -- Line: 11
    return a1.FormFactor
end

return function()
    -- Line: 17
    -- upvalues: useSelector (val), selectFormFactor (val), FormFactor (val), FillBehavior (val)
    if useSelector(selectFormFactor) == FormFactor.COMPACT then
        return FillBehavior.Fill
    end

    return FillBehavior.Fit
end