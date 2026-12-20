-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.syncFriendsTabVisibility
-- Decompile time: 2.41 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local FriendsChatChannelAdded = require(ExpChat.Actions.FriendsChatChannelAdded)
local FriendsChatChannelRemoved = require(ExpChat.Actions.FriendsChatChannelRemoved)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local GetFriendsTabVisibilityStore = require(Parent.FriendsChat.GetFriendsTabVisibilityStore)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore

return function(a1)
    -- Line: 15
    -- upvalues: GetFriendsTabVisibilityStore (val), FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    -- upvalues: Signals (val), FriendsChatTabName (val), FriendsChatChannelAdded (val), FriendsChatChannelRemoved (val)
    local u3 = GetFriendsTabVisibilityStore(false)
    local u8 = if not FFlagExpChatUseChannelTabsStore then nil else GetChannelTabsStore(false)

    return Signals.createEffect(function(a1_2)
        -- Line: 19
        -- upvalues: u3 (val), u8 (val), FriendsChatTabName (upval), a1 (val), FriendsChatChannelAdded (upval)
        -- upvalues: FriendsChatChannelRemoved (upval)
        if u3.getIsFriendsTabVisible(a1_2) then
            if u8 then
                u8.addChannelTab(
                    {type = "FriendsChat", name = FriendsChatTabName},
                    nil
                )
                return
            end

            a1:dispatch((FriendsChatChannelAdded(FriendsChatTabName)))

            return
        end

        if u8 then
            u8.handleChannelRemoved(FriendsChatTabName)
            return
        end

        a1:dispatch((FriendsChatChannelRemoved(FriendsChatTabName)))
    end)
end