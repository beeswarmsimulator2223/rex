-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.hasUserSelectedTab
-- Decompile time: 1.01 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatUseChannelTabsStore = (require(Parent.SharedFlags)).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)

return function(a1) -- Line: 8; upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    if FFlagExpChatUseChannelTabsStore then
        return GetChannelTabsStore(false).getChannelTabsState(false).hasUserSelectedTab == true
    end

    local ChannelTabs = a1:getState().ChannelTabs
    local v1 = false

    if ChannelTabs ~= nil then
        v1 = ChannelTabs.hasUserSelectedTab == true
    end

    return v1
end