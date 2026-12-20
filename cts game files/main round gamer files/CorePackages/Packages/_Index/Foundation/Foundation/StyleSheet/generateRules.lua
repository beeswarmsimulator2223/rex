-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.StyleSheet.generateRules
-- Decompile time: 1.03 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)

require(Foundation.Providers.Style.Tokens)
require(script.Parent.Rules.Types)

local formatTokens = require(script.Parent.formatTokens)

return function(a1, a2) -- Line: 11; upvalues: formatTokens (val), Dash (val)
    local v1, v2, v3, v4 = a2(a1, (formatTokens(a1)))
    return Dash.joinArrays(v1, v2, v3), v1, v2, v3, v4
end