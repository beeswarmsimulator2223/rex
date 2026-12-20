-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.TabNavigation.selectTabByType
-- Decompile time: 4.48 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local TargetTextChannelPropertyChanged = ExpChatShared.Actions.TargetTextChannelPropertyChanged
local UniverseChatChannelSelected = ExpChatShared.Actions.UniverseChatChannelSelected
local FriendsChatChannelSelected = ExpChatShared.Actions.FriendsChatChannelSelected
local TextChatChannelSelected = ExpChatShared.Actions.TextChatChannelSelected
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore
local FFlagExpChatSelectTextChatTabByName = SharedFlags.FFlagExpChatSelectTextChatTabByName
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local isUserSelectedTabTracked = require(ExpChat.isUserSelectedTabTracked)

return function(a1, a2)
    -- Line: 42
    -- upvalues: isUserSelectedTabTracked (val), UniverseChatChannelSelected (val)
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), FriendsChatChannelSelected (val)
    -- upvalues: FFlagExpChatSelectTextChatTabByName (val), TextChatChannelSelected (val), FFlagExpChatStickyTabs (val)
    -- upvalues: TargetTextChannelPropertyChanged (val), GetChannelTabsStore (val)
    -- types: a1: function, a2: table
    local channelName = a2.channelName
    local tabType = a2.tabType
    local shouldReorderTabs = a2.shouldReorderTabs

    if tabType ~= "UniverseChat" then
        if FFlagExpChatUseChannelTabsStore then
            if not FFlagExpChatSelectTextChatTabByName then
                if a2.textChannel then
                    if not FFlagExpChatStickyTabs then
                        a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs))
                    else
                        a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs, true))
                    end
                end
            elseif tabType == "TextChat" then
                a1(TextChatChannelSelected(channelName, shouldReorderTabs))
            elseif a2.textChannel then
                if not FFlagExpChatStickyTabs then
                    a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs))
                else
                    a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs, true))
                end
            end
        elseif tabType == "FriendsChat" then
            a1(FriendsChatChannelSelected(channelName))
        elseif not FFlagExpChatSelectTextChatTabByName then
            if a2.textChannel then
                if not FFlagExpChatStickyTabs then
                    a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs))
                else
                    a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs, true))
                end
            end
        elseif tabType == "TextChat" then
            a1(TextChatChannelSelected(channelName, shouldReorderTabs))
        elseif a2.textChannel then
            if not FFlagExpChatStickyTabs then
                a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs))
            else
                a1(TargetTextChannelPropertyChanged(a2.textChannel, shouldReorderTabs, true))
            end
        end
    elseif not isUserSelectedTabTracked() then
        a1(UniverseChatChannelSelected(channelName))
    else
        a1(UniverseChatChannelSelected(channelName, true))
    end

    if FFlagExpChatUseChannelTabsStore then
        local v1 = GetChannelTabsStore(false)

        if isUserSelectedTabTracked() then
            v1.setTargetChannel(channelName, shouldReorderTabs, true)
            return
        end

        v1.setTargetChannel(channelName, shouldReorderTabs)
    end
end