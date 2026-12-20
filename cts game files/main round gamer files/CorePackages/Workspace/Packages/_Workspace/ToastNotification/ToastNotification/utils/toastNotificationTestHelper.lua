-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.utils.toastNotificationTestHelper
-- Decompile time: 6.00 ms

local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local RoactServices = require(Parent.RoactServices).RoactServices
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = (require(Parent.RobloxAppLocales)).Localization
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local u39 = {
    themeName = ColorMode.Dark,
    fontName = (require(Parent.Style)).Constants.FontName.Gotham,
}
u39.Tokens = {Global = {Size_350 = 28, Size_500 = 40}}
local u45 = {}
u45.ScreenSize = Vector2.new(500, 500)
u45.SetAlias = {Aliases = {byUserId = {["1"] = "foo"}}}

local function u54(a1, a2) -- Line: 43; upvalues: Rodux (val)
    return Rodux.Store.new(
        a2
            or function(a1) -- Line: 44
                return a1
            end,
        a1 or {},
        {Rodux.thunkMiddleware}
    )
end

local u57 = Localization.new("en-us")

return {
    mockServices = function(a1)
        -- Line: 53
        -- upvalues: React (val), RoactRodux (val), u54 (val), u45 (val), FoundationProvider (val), ColorMode (val)
        -- upvalues: AppStyleProvider (val), u39 (val), LocalizationProvider (val), u57 (val), RoactServices (val)
        return (React.createElement(
            RoactServices.ServiceProvider,
            {},
            {
                storeProvider = React.createElement(
                    RoactRodux.StoreProvider,
                    {store = u54(u45)},
                    {
                        foundationProvider = React.createElement(
                            FoundationProvider,
                            {colorMode = ColorMode.Dark},
                            {
                                styleProvider = React.createElement(
                                    AppStyleProvider,
                                    {style = u39},
                                    {
                                        localizationProvider = React.createElement(
                                            LocalizationProvider,
                                            {localization = u57},
                                            a1
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        ))
    end,
}