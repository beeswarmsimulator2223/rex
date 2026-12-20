-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Localization.withLocalization
-- Decompile time: 0.78 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local LocalizationConsumer = require(script.Parent.LocalizationConsumer)

return function(a1) -- Line: 9; upvalues: t (val), Roact (val), LocalizationConsumer (val)
    assert((t.table(a1)))
    return function(a1_2) -- Line: 12; upvalues: t (upval), Roact (upval), LocalizationConsumer (upval), a1 (val)
        assert((t.callback(a1_2)))
        return Roact.createElement(
            LocalizationConsumer,
            {render = a1_2, stringsToBeLocalized = a1}
        )
    end
end