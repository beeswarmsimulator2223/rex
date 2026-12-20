-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ExternalNavigation.requestSelectTab
-- Decompile time: 1.39 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore

return function(a1, a2)
    -- Line: 14
    -- upvalues: ExpChatShared (val), FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    -- types: a1: string, a2: boolean?
    local store = ExpChatShared.context.store

    if store == nil then
        return false
    end

    if FFlagExpChatUseChannelTabsStore then
        local v1 = GetChannelTabsStore(false)

        if v1.getChannelTabsState(false).allChannelTabs[a1] == nil then
            return false
        end

        v1.setTargetChannel(a1, false, a2)

        return true
    end

    local ChannelTabs = store:getState().ChannelTabs

    if ChannelTabs ~= nil and ChannelTabs.allChannelTabs[a1] ~= nil then
        return true
    end

    return false
end