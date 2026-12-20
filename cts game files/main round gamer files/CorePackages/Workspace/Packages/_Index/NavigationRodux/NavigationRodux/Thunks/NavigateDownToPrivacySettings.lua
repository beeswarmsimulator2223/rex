-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateDownToPrivacySettings
-- Decompile time: 0.99 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ArgCheck = require(Parent.ArgCheck)
local NavigateDown = require(NavigationRodux.Thunks.NavigateDown)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local AppPage = RobloxAppEnums.AppPage
local UrlBuilder = UrlBuilder_2.UrlBuilder

return function(a1) -- Line: 12; upvalues: ArgCheck (val), NavigateDown (val), AppPage (val), UrlBuilder (val)
    ArgCheck.isTypeOrNil(a1, "function", "onClose")
    return NavigateDown({
        name = AppPage.SettingsSubPage,
        detail = UrlBuilder.static.settings.privacy(),
        extraProps = {titleKey = "Feature.AccountSettings.Heading.Tab.Privacy", onClose = a1},
    })
end