-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.useIsUserBlocked
-- Decompile time: 1.67 ms

local Parent = (script:FindFirstAncestor("UserSearch")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1) -- Line: 6; upvalues: useSelector (val); types: a1: string
    return useSelector(function(a1_2) -- Line: 7; upvalues: a1 (val)
        local PlayerContextualMenu = a1_2.PlayerContextualMenu

        if not PlayerContextualMenu then
            return false
        end

        local UserBlocking = PlayerContextualMenu.UserBlocking
        local isBlockedByMe = if not UserBlocking then
            PlayerContextualMenu.IsBlockedByMe
        else
            UserBlocking.isBlockedByMe

        if isBlockedByMe then
            return isBlockedByMe[a1] == true
        end

        return false
    end)
end