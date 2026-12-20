-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.withLocalization
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("Localization").Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local LocalizationConsumer = require(script.Parent.LocalizationConsumer)

return function(a1) -- Line: 7; upvalues: ArgCheck (val), React (val), LocalizationConsumer (val)
    ArgCheck.isType(a1, "table", "stringsToBeLocalized passed to withLocalization()")
    return function(a1_2)
        -- Line: 10
        -- upvalues: ArgCheck (upval), React (upval), LocalizationConsumer (upval), a1 (val)
        ArgCheck.isType(a1_2, "function", "render passed to withLocalization()")
        return React.createElement(
            LocalizationConsumer,
            {render = a1_2, stringsToBeLocalized = a1}
        )
    end
end