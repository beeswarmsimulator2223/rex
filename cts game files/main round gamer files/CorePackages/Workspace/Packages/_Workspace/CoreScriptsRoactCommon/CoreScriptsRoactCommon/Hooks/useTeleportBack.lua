-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Hooks.useTeleportBack
-- Decompile time: 0.53 ms

local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local TeleportBack = require(CoreScriptsRoactCommon.Traversal.TeleportBack)
local React = require(Parent.React)

return function(a1) -- Line: 7; upvalues: React (val), TeleportBack (val); types: a1: number?
    return React.useCallback(
        function() -- Line: 8; upvalues: TeleportBack (upval), a1 (val)
            TeleportBack(a1)
        end,
        {}
    )
end