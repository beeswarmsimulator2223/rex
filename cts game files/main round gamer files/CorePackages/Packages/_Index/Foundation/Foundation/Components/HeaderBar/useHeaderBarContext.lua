-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.useHeaderBarContext
-- Decompile time: 0.56 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local HeaderBarContext = require(Foundation.Components.HeaderBar.HeaderBarContext)

return function() -- Line: 8; upvalues: React (val), HeaderBarContext (val)
    return React.useContext(HeaderBarContext.Context)
end