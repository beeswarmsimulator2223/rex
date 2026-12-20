-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.hideWindow
-- Decompile time: 0.72 ms

local Parent = script.Parent.Parent
local SetWindowState = require(Parent.Actions.SetWindowState)
local WindowState = require(Parent.Enums.WindowState)
local Thunk = require(Parent.Thunk)

return function() -- Line: 7; upvalues: Thunk (val), SetWindowState (val), WindowState (val)
    return Thunk.new(
        script.Name,
        {},
        function(a1, a2) -- Line: 8; upvalues: SetWindowState (upval), WindowState (upval)
            return a1:dispatch((SetWindowState(WindowState.Hidden)))
        end
    )
end