-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isMessageForOpenChannel
-- Decompile time: 2.81 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStore = if not FFlagExpChatUseChannelTabsStore then
    nil
else
    require(ExpChat.Stores.GetChannelTabsStore)

local function getOpenChannelName(a1)
    -- Line: 10
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    local TextChannels = a1.TextChannels

    if TextChannels == nil then
        return nil
    end

    local targetTextChannel = TextChannels.targetTextChannel

    if targetTextChannel ~= nil and targetTextChannel.Name ~= nil then
        return targetTextChannel.Name
    end

    local selectedChannelName = TextChannels.selectedChannelName
    local ChannelTabs = if not FFlagExpChatUseChannelTabsStore then
        a1.ChannelTabs
    else
        GetChannelTabsStore(false).getChannelTabsState(false)

    if selectedChannelName ~= nil
        and ChannelTabs ~= nil
        and ChannelTabs.allChannelTabs[selectedChannelName] ~= nil then
        return selectedChannelName
    end

    if ChannelTabs ~= nil then
        return ChannelTabs.selectedTabName or "RBXGeneral"
    end

    return selectedChannelName
end

local function getMessageChannelName(a1, a2) -- Line: 37; types: a1: userdata, a2: string?
    local Name

    if a2 ~= nil then
        Name = a2

        if Name == "RBXSystem" then
            Name = "RBXGeneral"
        end

        return Name
    end

    if a1.TextChannel == nil then
        return nil
    end

    Name = a1.TextChannel.Name

    if Name == "RBXSystem" then
        Name = "RBXGeneral"
    end

    return Name
end

return function(a1, a2, a3) -- Line: 54; upvalues: getOpenChannelName (val); types: a2: userdata, a3: string?
    local Name, v1
    local v2 = getOpenChannelName(a1)

    if a3 ~= nil then
        Name = a3

        if Name == "RBXSystem" then
            Name = "RBXGeneral"
        end

        v1 = Name
    elseif a2.TextChannel == nil then
        v1 = nil
    else
        Name = a2.TextChannel.Name

        if Name == "RBXSystem" then
            Name = "RBXGeneral"
        end

        v1 = Name
    end

    if v2 ~= nil and v1 ~= nil then
        return v1 == v2
    end

    return true
end