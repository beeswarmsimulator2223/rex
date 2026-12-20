-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.withTokens_DEPRECATED
-- Decompile time: 0.79 ms

local Parent = script.Parent
local Parent_2 = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent_2.React)

require(Parent.Tokens)

local TokensContext = require(Parent.TokensContext)

return function(a1) -- Line: 17; upvalues: React (val), TokensContext (val); types: a1: function
    return React.createElement(
        TokensContext.Consumer,
        {render = a1}
    )
end