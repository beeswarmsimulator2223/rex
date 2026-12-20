-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useReportAppThemeToBuildLaunch
-- Decompile time: 1.22 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: Foundation (val), React (val), BuildModeLaunch (val); types: a1: boolean
    local Config = Foundation.Hooks.useTokens().Config
    local Name = if Config == nil then
        nil
    else
        if Config.Theme == nil then nil else Config.Theme.Name

    if not Name then
        Name = Foundation.Enums.ThemeName.Default
    end

    local v1 = {a1, Name}
    React.useEffect(
        function() -- Line: 17; upvalues: a1 (val), BuildModeLaunch (upval), Name (val)
            if a1 then
                BuildModeLaunch:setAppThemeName(Name)
            end
        end,
        v1
    )
end