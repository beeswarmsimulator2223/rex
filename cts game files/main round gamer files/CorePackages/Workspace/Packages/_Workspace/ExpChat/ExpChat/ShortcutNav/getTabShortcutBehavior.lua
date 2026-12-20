-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ShortcutNav.getTabShortcutBehavior
-- Decompile time: 1.46 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local FriendsChatFocus = require(Parent.FriendsChat.FriendsChatFocus)
local GetFocusNavigationStore = require(ExpChat.Stores.GetFocusNavigationStore)
local TabTypes = ExpChatShared.TabTypes
local u19 = {}

function u19.canOpenChat() -- Line: 44
    return false
end

function u19.focus(a1) -- Line: 54; upvalues: GetFocusNavigationStore (val); types: a1: table
    GetFocusNavigationStore(false).requestChatInputBarFocus()
    return Enum.ContextActionResult.Sink
end

local u21 = {canOpenChat = FriendsChatFocus.canFocus}

function u21.focus(a1) -- Line: 64; upvalues: FriendsChatFocus (val); types: a1: table
    return FriendsChatFocus.focus(a1.keyCode)
end

return function(a1) -- Line: 69; upvalues: u21 (val), u19 (val), TabTypes (val)
    if a1 == "FriendsChat" then
        return u21
    end

    if a1 == "TextChat" or a1 == "UniverseChat" then
        return u19
    end

    return TabTypes.unreachable(a1)
end