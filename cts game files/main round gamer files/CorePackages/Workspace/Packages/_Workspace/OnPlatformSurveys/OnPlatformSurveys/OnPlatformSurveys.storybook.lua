-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys["OnPlatformSurveys.storybook"]
-- Decompile time: 3.15 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local MockProviders = require(OnPlatformSurveys.MockProviders)
local u24 = {Dark = ColorMode.Dark, Light = ColorMode.Light}

local function union(a1, a2) -- Line: 26; types: a1: table, a2: table?
    local v1 = table.clone(a1)

    if a2 then
        for i, j in a2 do
            v1[i] = j
        end
    end

    return v1
end

return {
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 39
        -- upvalues: React (val), MockProviders (val), FoundationProvider (val), u24 (val), ColorMode (val)
        -- upvalues: Device (val)
        return function(a1_2)
            -- Line: 40
            -- upvalues: React (upval), MockProviders (upval), FoundationProvider (upval), u24 (upval)
            -- upvalues: ColorMode (upval), Device (upval), a1 (val)
            local props = a1_2.definition and a1_2.definition.props or {}
            local v1 = table.clone(a1_2)

            if props then
                for i, j in props do
                    v1[i] = j
                end
            end

            local createElement = React.createElement
            local v2 = MockProviders
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {}
            local Dark = u24[a1_2.theme] or ColorMode.Dark
            v4.colorMode = Dark
            local Phone = Device[a1_2.platform] or Device.Phone
            v4.device = Phone
            v4.preferences = a1_2.settings
            v4.overlayGui = a1_2.focus
            local v5 = {story = React.createElement(a1, v1)}
            v3.FoundationProvider = createElement_2(FoundationProvider, v4, v5)

            return createElement(
                v2,
                {},
                v3
            )
        end
    end,
    storyRoots = {OnPlatformSurveys},
}