-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EconomyCommonCoreScriptHooks.EconomyCommonCoreScriptHooks.useScreenSize
-- Decompile time: 0.49 ms

local Parent = (script:FindFirstAncestor("EconomyCommonCoreScriptHooks")).Parent
local React = require(Parent.React)
local ScreenSizeContext = require(script.Parent.ScreenSizeContext)

return function() -- Line: 7; upvalues: React (val), ScreenSizeContext (val)
    return React.useContext(ScreenSizeContext)
end