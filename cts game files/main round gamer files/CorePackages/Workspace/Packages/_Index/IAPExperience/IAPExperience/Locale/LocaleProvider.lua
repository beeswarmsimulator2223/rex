-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Locale.LocaleProvider
-- Decompile time: 0.76 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local LocaleRoactContext = require(Parent_2.LocaleRoactContext)
local Localization = (require(Parent.RobloxAppLocales)).Localization
local v1 = Roact.Component:extend("LocaleProvider")
v1.validateProps = t.interface({locale = t.string})

function v1.render(a1) -- Line: 19; upvalues: Localization (val), Roact (val), LocaleRoactContext (val)
    return Roact.createElement(
        LocaleRoactContext.Provider,
        {value = Localization.new(a1.props.locale)},
        a1.props[Roact.Children]
    )
end

return v1