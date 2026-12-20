-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioWidgets.useWidgetsContext
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)

require(script.Parent.Types)

local WidgetsContext = require(script.Parent.WidgetsContext)

return function() -- Line: 11; upvalues: React (val), WidgetsContext (val)
    local v1 = React.useContext(WidgetsContext)

    if v1 == nil then
        error("useWidgetsContext must be used within a WidgetsProvider")
    end

    return v1
end