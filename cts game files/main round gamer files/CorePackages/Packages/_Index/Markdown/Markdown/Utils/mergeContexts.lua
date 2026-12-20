-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.mergeContexts
-- Decompile time: 0.75 ms

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local Dash = require(Parent.Dash)

require(Markdown.Types)

return function(a1, a2) -- Line: 7; upvalues: Dash (val)
    return Dash.joinDeep(a1, a2)
end