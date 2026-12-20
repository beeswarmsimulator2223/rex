-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments["Moments.storybook"]
-- Decompile time: 3.59 ms

local LocalizationService = game:GetService("LocalizationService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Localization = (require(Parent.RobloxAppLocales)).Localization
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local u33 = {Dark = ColorMode.Dark, Light = ColorMode.Light}

return {
    name = "Moments",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 31
        -- upvalues: React (val), Localization (val), LocalizationService (val), LocalizationProvider (val)
        -- upvalues: FoundationProvider (val), u33 (val), ColorMode (val), Device (val)
        return function(a1_2)
            -- Line: 32
            -- upvalues: React (upval), Localization (upval), LocalizationService (upval), LocalizationProvider (upval)
            -- upvalues: FoundationProvider (upval), u33 (upval), ColorMode (upval), Device (upval), a1 (val)
            local v1 = React.useMemo(
                function() -- Line: 33; upvalues: Localization (upval), LocalizationService (upval)
                    return Localization.new(LocalizationService.RobloxLocaleId)
                end,
                {}
            )
            local createElement = React.createElement
            local v2 = LocalizationProvider
            local v3 = {}
            local createElement_2 = React.createElement
            local v4 = {}
            local Dark = u33[a1_2.theme] or ColorMode.Dark
            v4.colorMode = Dark
            local Phone = Device[a1_2.platform] or Device.Phone
            v4.device = Phone
            v4.preferences = a1_2.settings
            local settings = a1_2.settings and a1_2.settings.scale
            v4.scale = settings
            local v5 = {Child = React.createElement(a1, a1_2)}
            v3.Foundation = createElement_2(FoundationProvider, v4, v5)

            return createElement(
                v2,
                {localization = v1},
                v3
            )
        end
    end,
    storyRoots = {Moments},
}