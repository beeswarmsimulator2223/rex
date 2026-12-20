-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Layout.LayerCollector.withLayerCollectorProvider
-- Decompile time: 1.20 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local LayerCollectorContext = require(script.Parent.LayerCollectorContext)

return function(a1) -- Line: 9; upvalues: Roact (val), LayerCollectorContext (val)
    return Roact.createElement(
        LayerCollectorContext.Consumer,
        {render = a1}
    )
end