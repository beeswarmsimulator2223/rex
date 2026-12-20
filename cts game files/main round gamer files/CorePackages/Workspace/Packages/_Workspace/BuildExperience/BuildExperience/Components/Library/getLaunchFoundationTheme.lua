-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.getLaunchFoundationTheme
-- Decompile time: 4.47 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildModeLaunch = require(Parent.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local Foundation = require(Parent.Foundation)
local ColorMode = Foundation.Enums.ColorMode

local function toThemeName(a1) -- Line: 9; upvalues: Foundation (val); types: a1: string?
    if a1 == nil then
        return nil
    end

    for i, j in Foundation.Enums.ThemeName do
        if j == a1 then
            return a1
        end
    end

    return nil
end

return function(a1)
    -- Line: 28
    -- upvalues: BuildModeLaunch (val), ColorMode (val), Foundation (val)
    -- types: a1: string
    local v1 = BuildModeLaunch:getLaunchSelectedTheme() or a1
    local v2 = BuildModeLaunch:getLaunchThemeName()
    local v3 = {}
    local Light = if v1 ~= "light" then ColorMode.Dark else ColorMode.Light
    v3.colorMode = Light

    if v2 ~= nil then
        for i, j in Foundation.Enums.ThemeName do
            if j == v2 then
                v3.themeName = v2
                return v3
            end
        end
    end

    v3.themeName = nil

    return v3
end