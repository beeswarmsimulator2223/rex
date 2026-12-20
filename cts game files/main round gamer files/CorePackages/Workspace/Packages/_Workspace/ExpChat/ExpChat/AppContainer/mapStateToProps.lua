-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppContainer.mapStateToProps
-- Decompile time: 7.54 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatNewInputBar = require(ExpChat.Flags.FFlagExpChatNewInputBar)
local FFlagExpChatFixInputBarOrphanBorder = require(ExpChat.Flags.FFlagExpChatFixInputBarOrphanBorder)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatUseChatConfigStore = SharedFlags.FFlagExpChatUseChatConfigStore
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore

local function getIsChatInputBarVisible(a1, a2)
    -- Line: 17
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val)
    -- types: a2: boolean
    local isChatInputBarEnabled = a1.ChatVisibility.isChatInputBarEnabled

    if GetFFlagTextChatEnableUniverseChatTabs() and a2 and isChatInputBarEnabled._propertyEnabled ~= nil then
        return isChatInputBarEnabled._topBarVisibility
            and isChatInputBarEnabled._coreGuiEnabled and not isChatInputBarEnabled._devTextBoxEnabled
    end

    return isChatInputBarEnabled.value
end

local function getSelectedTabType(a1) -- Line: 28
    local ChannelTabs = a1.ChannelTabs

    if ChannelTabs ~= nil
        and ChannelTabs.allChannelTabs ~= nil
        and ChannelTabs.selectedTabName ~= nil then
        local v1 = ChannelTabs.allChannelTabs[ChannelTabs.selectedTabName]
        return v1 and v1.Type or nil
    end

    return nil
end

return function(a1, a2)
    -- Line: 37
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    -- upvalues: selectSelectedTabName (val), FriendsChatTabName (val), FFlagExpChatFixInputBarOrphanBorder (val)
    -- upvalues: FFlagExpChatUseChatConfigStore (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagExpChatNewInputBar (val)
    local _topBarVisibility_2, selectedTabType, v1, v2
    local ChannelTabs = if not FFlagExpChatUseChannelTabsStore then a1.ChannelTabs else nil
    local v3 = if FFlagExpChatUseChannelTabsStore then
        nil
    else
        if not GetFFlagTextChatEnableUniverseChatTabs() then nil else selectSelectedTabName(a1)
    local v4 = if not FFlagExpChatUseChannelTabsStore then
        v3 == "RBXGlobal"
    else
        a2.isGlobalTabSelected == true
    local hasGlobalChannelTab = if not FFlagExpChatUseChannelTabsStore then
        false
    else
        a2.hasGlobalChannelTab

    if not FFlagExpChatUseChannelTabsStore and GetFFlagTextChatEnableUniverseChatTabs() then
        local v5 = false

        if ChannelTabs ~= nil then
            v5 = false

            if ChannelTabs.allChannelTabs ~= nil then
                v5 = ChannelTabs.allChannelTabs.RBXGlobal ~= nil
            end
        end

        hasGlobalChannelTab = v5
    end

    local hasFriendsChannelTab = if not FFlagExpChatUseChannelTabsStore then
        false
    else
        a2.hasFriendsChannelTab

    if not FFlagExpChatUseChannelTabsStore then
        local v6 = false

        if ChannelTabs ~= nil then
            v6 = false

            if ChannelTabs.allChannelTabs ~= nil then
                v6 = ChannelTabs.allChannelTabs[FriendsChatTabName] ~= nil
            end
        end

        hasFriendsChannelTab = v6
    end

    if not FFlagExpChatUseChannelTabsStore then
        local ChannelTabs_2 = a1.ChannelTabs

        if ChannelTabs_2 == nil or ChannelTabs_2.allChannelTabs == nil then
            selectedTabType = nil
        elseif ChannelTabs_2.selectedTabName ~= nil then
            v2 = ChannelTabs_2.allChannelTabs[ChannelTabs_2.selectedTabName]
            selectedTabType = v2 and v2.Type or nil
        else
            selectedTabType = nil
        end
    else
        selectedTabType = a2.selectedTabType
    end

    v2 = not (selectedTabType == "FriendsChat")
    local v7 = {}

    if not FFlagExpChatFixInputBarOrphanBorder then
        local isChatInputBarEnabled_2 = a1.ChatVisibility.isChatInputBarEnabled
        _topBarVisibility_2 = if not GetFFlagTextChatEnableUniverseChatTabs() then
            isChatInputBarEnabled_2.value
        else
            if not v4 then
                isChatInputBarEnabled_2.value
            else
                if isChatInputBarEnabled_2._propertyEnabled == nil then
                    isChatInputBarEnabled_2.value
                else
                    isChatInputBarEnabled_2._topBarVisibility
                        and isChatInputBarEnabled_2._coreGuiEnabled
                            and not isChatInputBarEnabled_2._devTextBoxEnabled
    else
        local isChatInputBarEnabled = a1.ChatVisibility.isChatInputBarEnabled
        local _topBarVisibility = if not GetFFlagTextChatEnableUniverseChatTabs() then
            isChatInputBarEnabled.value
        else
            if not v4 then
                isChatInputBarEnabled.value
            else
                if isChatInputBarEnabled._propertyEnabled == nil then
                    isChatInputBarEnabled.value
                else
                    isChatInputBarEnabled._topBarVisibility
                        and isChatInputBarEnabled._coreGuiEnabled
                            and not isChatInputBarEnabled._devTextBoxEnabled
        _topBarVisibility_2 = _topBarVisibility and v2
    end

    v7.isChatInputBarVisible = _topBarVisibility_2
    v7.isChatWindowVisible = a1.ChatVisibility.isChatWindowEnabled.value
    local value = a1.ChatVisibility.isChannelBarEnabled.value
        or GetFFlagTextChatEnableUniverseChatTabs()
            and hasGlobalChannelTab and a1.ChatVisibility.isChatWindowEnabled.value
            or hasFriendsChannelTab and a1.ChatVisibility.isChatWindowEnabled.value
    v7.isChannelBarVisible = value
    local _topBarVisibility_3 = a1.ChatVisibility.isChatInputBarEnabled._topBarVisibility
        and a1.ChatVisibility.isChatWindowEnabled._topBarVisibility
    v7.chatTopBarVisibility = _topBarVisibility_3
    v7.chatLayoutAlignment = a1.ChatLayout.Alignment
    v7.chatWindowSettings = if not FFlagExpChatUseChatConfigStore then
        a1.ChatLayout.ChatWindowSettings
    else
        nil
    v7.clientSettings = a1.ClientSettings
    v7.selectedTabType = if not FFlagExpChatUseChannelTabsStore then selectedTabType else nil
    v7.renderingFriends = v1
    v7.isExperienceChatRendered = v2
    v7.targetTextChannel = if FFlagExpChatPresetChatEnabled then
        a1.TextChannels and a1.TextChannels.targetTextChannel
    else
        if not FFlagExpChatNewInputBar then
            nil
        else
            a1.TextChannels and a1.TextChannels.targetTextChannel

    return v7
end