-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.mockStyleAndLocalizationComponent
-- Decompile time: 1.02 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local UIBlox = require(Parent_2.UIBlox)
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Constants = UIBlox.App.Style.Constants
local Dark = (require(Parent_2.Foundation)).Enums.ColorMode.Dark
local Gotham = Constants.FontName.Gotham
local LocaleProvider = require(Parent.Locale.LocaleProvider)

return function(a1)
    -- Line: 17
    -- upvalues: Roact (val), LocaleProvider (val), AppStyleProvider (val), Dark (val), Gotham (val)
    return Roact.createElement(
        LocaleProvider,
        {
            locale = "en-us",
            render = function()
                -- Line: 20
                -- upvalues: Roact (upval), AppStyleProvider (upval), Dark (upval), Gotham (upval), a1 (val)
                return Roact.createElement(
                    AppStyleProvider,
                    {style = {themeName = Dark, fontName = Gotham}},
                    {
                        Roact.createElement(
                            "Frame",
                            {Size = UDim2.new(1, 0, 1, 0)},
                            a1
                        ),
                    }
                )
            end,
        }
    )
end