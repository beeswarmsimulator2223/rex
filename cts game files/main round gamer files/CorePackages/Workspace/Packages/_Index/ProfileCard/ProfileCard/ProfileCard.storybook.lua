-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileCard.ProfileCard["ProfileCard.storybook"]
-- Decompile time: 3.67 ms

local LocalizationService = game:GetService("LocalizationService")
local ProfileCard = script:FindFirstAncestor("ProfileCard")
local Parent = ProfileCard.Parent
local Foundation = require(Parent.Foundation)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local Localization = require(Parent.Dev.RobloxAppLocales).Localization
local UIBlox = require(Parent.UIBlox)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local FoundationProvider = Foundation.FoundationProvider
local u52 = {Default = ColorMode.Dark, Dark = ColorMode.Dark, Light = ColorMode.Light}

local function isControlEnabled(a1, a2) -- Line: 32; types: a1: table?, a2: string
    local v1

    if a1 == nil then
        return false
    end

    if a1[a2] == true then
        return true
    end

    for i, j in a1 do
        if type(i) == "string" then
            v1 = #a2

            if string.sub(i, 1, v1) == a2 and j == true then
                return true
            end
        end
    end

    return false
end

return {
    name = "ProfileCard",
    roact = React,
    reactRoblox = ReactRoblox,
    mapStory = function(a1)
        -- Line: 47
        -- upvalues: React (val), Localization (val), LocalizationService (val), u52 (val), isControlEnabled (val)
        -- upvalues: LocalizationProvider (val), RoactAppPolicy (val), AppFeaturePolicies (val)
        -- upvalues: FoundationProvider (val), Device (val), AppStyleProvider (val)
        return function(a1_2)
            -- Line: 48
            -- upvalues: React (upval), Localization (upval), LocalizationService (upval), u52 (upval)
            -- upvalues: isControlEnabled (upval), LocalizationProvider (upval), RoactAppPolicy (upval)
            -- upvalues: AppFeaturePolicies (upval), FoundationProvider (upval), Device (upval)
            -- upvalues: AppStyleProvider (upval), a1 (val)
            local v1 = React.useMemo(
                function() -- Line: 49; upvalues: Localization (upval), LocalizationService (upval)
                    return Localization.new(LocalizationService.RobloxLocaleId)
                end,
                {}
            )
            local Default = u52[a1_2.theme] or u52.Default
            local v2 = isControlEnabled(a1_2.controls, "showUncheckedBadge")
            local createElement = React.createElement
            local v3 = LocalizationProvider
            local v4 = {}
            local createElement_2 = React.createElement
            local Provider = RoactAppPolicy.Provider
            local v5 = {
                key = tostring(v2),
                policy = {AppFeaturePolicies},
                policyData = {ShowUncheckedBadge = v2},
            }
            local v6 = {}
            local createElement_3 = React.createElement
            local v7 = {colorMode = Default}
            local Desktop = Device[a1_2.platform] or Device.Desktop
            v7.device = Desktop
            v7.preferences = a1_2.settings
            local settings = a1_2.settings and a1_2.settings.scale
            v7.scale = settings
            local v8 = {
                AppStyle = React.createElement(
                    AppStyleProvider,
                    {style = {fontName = "Gotham", themeName = Default}},
                    {Story = React.createElement(a1, a1_2)}
                ),
            }
            v6.Foundation = createElement_3(FoundationProvider, v7, v8)
            v4.Policy = createElement_2(Provider, v5, v6)

            return createElement(
                v3,
                {localization = v1},
                v4
            )
        end
    end,
    storyRoots = {ProfileCard},
}