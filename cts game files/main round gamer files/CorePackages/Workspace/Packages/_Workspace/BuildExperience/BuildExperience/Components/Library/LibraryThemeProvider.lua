-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryThemeProvider
-- Decompile time: 4.08 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useSelectedTheme = require(Parent.RoactUtils).Hooks.useSelectedTheme
local FFlagBuildExperienceLibraryAppTheme = require(Parent.SharedFlags).FFlagBuildExperienceLibraryAppTheme
local getLaunchFoundationTheme = if not FFlagBuildExperienceLibraryAppTheme then
    nil
else
    require(script.Parent.getLaunchFoundationTheme)
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function useReducedMotion() -- Line: 21; upvalues: React (val), UserGameSettings (val)
    local v1, u5 = React.useState(UserGameSettings.ReducedMotion)
    React.useEffect(
        function() -- Line: 23; upvalues: u5 (val), UserGameSettings (upval)
            u5(UserGameSettings.ReducedMotion)

            local u12 = (UserGameSettings:GetPropertyChangedSignal("ReducedMotion")):Connect(function()
                -- Line: 25
                -- upvalues: u5 (upval), UserGameSettings (upval)
                u5(UserGameSettings.ReducedMotion)
            end)

            return function() -- Line: 28; upvalues: u12 (val)
                u12:Disconnect()
            end
        end,
        {}
    )

    return v1
end

return function(a1)
    -- Line: 35
    -- upvalues: useSelectedTheme (val), useReducedMotion (val), FFlagBuildExperienceLibraryAppTheme (val)
    -- upvalues: getLaunchFoundationTheme (val), React (val), Foundation (val)
    -- types: a1: table
    local v1 = useSelectedTheme()
    local v2 = useReducedMotion()
    local v3 = FFlagBuildExperienceLibraryAppTheme and a1.keepDark == true
    local v4 = if not FFlagBuildExperienceLibraryAppTheme then
        nil
    else
        if v3 then nil else getLaunchFoundationTheme(v1)
    local createElement = React.createElement
    local FoundationProvider = Foundation.FoundationProvider
    local v5 = {}
    local Dark = if not v3 then
        if v4 == nil then
            if v1 ~= "light" then
                Foundation.Enums.ColorMode.Dark
            else
                Foundation.Enums.ColorMode.Light
        else
            v4.colorMode
    else
        Foundation.Enums.ColorMode.Dark
    v5.colorMode = Dark
    v5.themeName = if v4 == nil then nil else v4.themeName
    v5.overlayGui = {DisplayOrder = a1.displayOrder}
    v5.preferences = {reducedMotion = v2}

    return createElement(FoundationProvider, v5, a1.children)
end