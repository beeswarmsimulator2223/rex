-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.selectSelectedTabName
-- Decompile time: 1.13 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatUseChannelTabsStore = (require(Parent.SharedFlags)).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)

return function(a1) -- Line: 12; upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    if FFlagExpChatUseChannelTabsStore then
        return GetChannelTabsStore(false).getSelectedTabName(false)
    end

    if a1 ~= nil then
        return a1.ChannelTabs.selectedTabName
    end

    return nil
end