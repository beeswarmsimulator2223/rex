-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.useTokens
-- Decompile time: 0.69 ms

local Parent = script.Parent
local Parent_2 = (script:FindFirstAncestor("Foundation")).Parent

require(Parent.Tokens)

local TokensContext = require(Parent.TokensContext)
local React = require(Parent_2.React)

return function() -- Line: 10; upvalues: React (val), TokensContext (val)
    return (React.useContext(TokensContext))
end