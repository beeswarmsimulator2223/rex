-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.useTextSizeOffset
-- Decompile time: 0.78 ms

local Parent = script.Parent
local Parent_2 = (script:FindFirstAncestor("Foundation")).Parent
local TextSizeOffsetContext = require(Parent.TextSizeOffsetContext)
local React = require(Parent_2.React)

return function() -- Line: 8; upvalues: React (val), TextSizeOffsetContext (val)
    return React.useContext(TextSizeOffsetContext)
end