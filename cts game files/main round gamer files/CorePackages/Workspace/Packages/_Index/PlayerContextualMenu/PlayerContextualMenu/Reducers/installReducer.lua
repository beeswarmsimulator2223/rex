-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Reducers.installReducer
-- Decompile time: 0.62 ms

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local Rodux = require(Parent.Rodux)
local UserBlocking = require(PlayerContextualMenu.Rodux.UserBlocking)
local FFlagUserBlockingApiPlayerContextMenuEnabled = require(PlayerContextualMenu.Flags.FFlagUserBlockingApiPlayerContextMenuEnabled)

return function()
    -- Line: 9
    -- upvalues: Rodux (val), FFlagUserBlockingApiPlayerContextMenuEnabled (val), UserBlocking (val)
    return Rodux.combineReducers({
        IsBlockedByMe = if FFlagUserBlockingApiPlayerContextMenuEnabled then
            nil
        else
            require(script.Parent.IsBlockedByMe),
        UserBlocking = if not FFlagUserBlockingApiPlayerContextMenuEnabled then nil else UserBlocking.installReducer(),
    })
end