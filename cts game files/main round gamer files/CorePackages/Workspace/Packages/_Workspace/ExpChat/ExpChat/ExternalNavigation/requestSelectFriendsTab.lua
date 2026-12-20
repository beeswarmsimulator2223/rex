-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ExternalNavigation.requestSelectFriendsTab
-- Decompile time: 2.97 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local requestSelectTab = require(ExpChat.ExternalNavigation.requestSelectTab)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local logStickyTabsExposure = require(ExpChat.StickyTabs.logStickyTabsExposure)
local FriendsChatChannelSelected = ExpChatShared.Actions.FriendsChatChannelSelected
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local FFlagExpChatStickyTabsLogExposure = require(ExpChat.Flags.FFlagExpChatStickyTabsLogExposure)

return function()
    -- Line: 21
    -- upvalues: ExpChatShared (val), FFlagExpChatStickyTabs (val), selectSelectedTabName (val), requestSelectTab (val)
    -- upvalues: FriendsChatTabName (val), FFlagExpChatStickyTabsLogExposure (val), logStickyTabsExposure (val)
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), FriendsChatChannelSelected (val)
    local store = ExpChatShared.context.store

    if store == nil then
        return false
    end

    local v1 = if not FFlagExpChatStickyTabs then nil else selectSelectedTabName(store:getState())

    if not requestSelectTab(FriendsChatTabName, if not FFlagExpChatStickyTabs then nil else true) then
        return false
    end

    if FFlagExpChatStickyTabs and FFlagExpChatStickyTabsLogExposure then
        logStickyTabsExposure(FriendsChatTabName, v1)
    end

    if not FFlagExpChatUseChannelTabsStore then
        store:dispatch((FriendsChatChannelSelected(FriendsChatTabName)))
    end

    return true
end