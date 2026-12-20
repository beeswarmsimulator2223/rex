-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Connection.LayoutValues
-- Decompile time: 1.26 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local LayoutValuesContext = require(script.Parent.LayoutValuesContext)

return {
    Provider = function(a1) -- Line: 7; upvalues: Roact (val), LayoutValuesContext (val)
        return Roact.createElement(
            LayoutValuesContext.Provider,
            {value = a1.layoutValues},
            Roact.oneChild(a1[Roact.Children])
        )
    end,
    Consumer = LayoutValuesContext.Consumer,
    WithLayoutValues = function(a1) -- Line: 13; upvalues: Roact (val), LayoutValuesContext (val)
        assert(type(a1) == "function", "Expect withLayoutValues callback to be a function.")
        return Roact.createElement(
            LayoutValuesContext.Consumer,
            {render = a1}
        )
    end,
}