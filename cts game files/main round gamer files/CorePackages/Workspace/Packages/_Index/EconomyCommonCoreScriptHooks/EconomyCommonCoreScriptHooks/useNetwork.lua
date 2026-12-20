-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EconomyCommonCoreScriptHooks.EconomyCommonCoreScriptHooks.useNetwork
-- Decompile time: 0.34 ms

local Parent = (script:FindFirstAncestor("EconomyCommonCoreScriptHooks")).Parent
local React = require(Parent.React)
local NetworkContext = require(script.Parent.NetworkContext)

return function() -- Line: 7; upvalues: React (val), NetworkContext (val)
    return React.useContext(NetworkContext)
end