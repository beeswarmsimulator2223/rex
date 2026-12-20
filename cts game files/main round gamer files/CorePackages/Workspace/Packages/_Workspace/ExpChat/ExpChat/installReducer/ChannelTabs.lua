-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.ChannelTabs
-- Decompile time: 52.99 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatShared = require(Parent.ExpChatShared)
local shouldRenderTextChannelInDefaultWindow = ExpChatShared.shouldRenderTextChannelInDefaultWindow
local getTextChannelDisplayMode = ExpChatShared.getTextChannelDisplayMode
local SharedFlags = require(Parent.SharedFlags)
local u28 = ExpChatShared.Logger:new("ExpChat/Reducers/" .. script.Name)
local Actions = ExpChat.Actions
local LocalTextChannelParticipantAdded = require(Actions.LocalTextChannelParticipantAdded)
local LocalTextChannelParticipantRemoved = ExpChatShared.Actions.LocalTextChannelParticipantRemoved
local TextChannelRemoved = ExpChatShared.Actions.TextChannelRemoved
local TargetTextChannelPropertyChanged = ExpChatShared.Actions.TargetTextChannelPropertyChanged
local TextChatChannelSelected = ExpChatShared.Actions.TextChatChannelSelected
local IncomingMessageReceived = require(Actions.IncomingMessageReceived)
local UniverseChatSystemMessageAdded = require(Actions.UniverseChatSystemMessageAdded)
local UniverseChatChannelAdded = require(Actions.UniverseChatChannelAdded)
local UniverseChatChannelSelected = ExpChatShared.Actions.UniverseChatChannelSelected
local FriendsChatChannelAdded = require(Actions.FriendsChatChannelAdded)
local FriendsChatChannelRemoved = require(Actions.FriendsChatChannelRemoved)
local FriendsChatChannelSelected = ExpChatShared.Actions.FriendsChatChannelSelected
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local MarkChannelUnreadForSystemMessage = require(Actions.MarkChannelUnreadForSystemMessage)
local MarkChannelUnreadForIncomingMessage = require(Actions.MarkChannelUnreadForIncomingMessage)
local SetChannelUnreadStatus = require(Actions.SetChannelUnreadStatus)
local FFlagExpChatUnreadTabIndicatorV2Window = require(ExpChat.Flags.FFlagExpChatUnreadTabIndicatorV2Window)
local getFFlagExpChatFixChannelTabsMidExperienceToggle = require(ExpChat.Flags.getFFlagExpChatFixChannelTabsMidExperienceToggle)
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local GetFFlagExpChatSuppressWelcomeMessageTabUnread = ExpChatShared.Flags.GetFFlagExpChatSuppressWelcomeMessageTabUnread
local ChannelTabsConfigurationEnabled = require(Actions.ChannelTabsConfigurationEnabled)
local shouldSuppressUnreadForTabMetadata = require(ExpChat.shouldSuppressUnreadForTabMetadata)
local isGlobalTabFirst = require(ExpChat.isGlobalTabFirst)
local getDefaultTabName = require(ExpChat.getDefaultTabName)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local isUserSelectedTabTracked = require(ExpChat.isUserSelectedTabTracked)
local canReplaceUserSelectedTab = require(ExpChat.canReplaceUserSelectedTab)

local function insertTabAndReorder(a1, a2) -- Line: 75; upvalues: Dictionary (val); types: a1: table, a2: table
    local TabIndex, join, v1
    local v2 = {[a2.Name] = a2}
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a1

    for i, j in a1, v3, v4 do
        TabIndex = j.TabIndex < v5.TabIndex and j.TabIndex or j.TabIndex + 1
        join = Dictionary.join
        v1 = {}
        v1[i] = (Dictionary.set(v6[i], "TabIndex", TabIndex))
        v2 = join(v2, v1)
    end

    return v2
end

local function hasFriendsTab(a1) -- Line: 93; upvalues: FriendsChatTabName (val); types: a1: table
    return a1[FriendsChatTabName] ~= nil
end

local function priorityTabCount(a1)
    -- Line: 99
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FriendsChatTabName (val)
    -- types: a1: table
    local v1 = a1.RBXGeneral ~= nil
    local v2 = GetFFlagTextChatEnableUniverseChatTabs() and a1.RBXGlobal ~= nil
    local v3 = (if not v1 then 0 else 1) + (if not v2 then 0 else 1)

    return v3 + (if not (a1[FriendsChatTabName] ~= nil) then 0 else 1)
end

local function nextDeveloperTabIndex(a1)
    -- Line: 109
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FriendsChatTabName (val)
    -- types: a1: table
    local v1 = a1.RBXGeneral ~= nil
    local v2 = GetFFlagTextChatEnableUniverseChatTabs() and a1.RBXGlobal ~= nil
    local v3 = (if not v1 then 0 else 1) + (if not v2 then 0 else 1)

    return v3 + (if not (a1[FriendsChatTabName] ~= nil) then 0 else 1) + 1
end

local function getPlatformTabIndex(a1, a2)
    -- Line: 117
    -- upvalues: FFlagExpChatGlobalTabDefault (val), isGlobalTabFirst (val)
    -- types: a1: string, a2: table
    if FFlagExpChatGlobalTabDefault and isGlobalTabFirst() then
        if a1 == "RBXGlobal" then
            return 1
        end

        if a2.RBXGlobal then
            return 2
        end

        return 1
    end

    if a1 == "RBXGeneral" then
        return 1
    end

    if a2.RBXGeneral then
        return 2
    end

    return 1
end

local function getFriendsTabIndex(a1)
    -- Line: 131
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val)
    -- types: a1: table
    local v1 = a1.RBXGeneral ~= nil
    local v2 = GetFFlagTextChatEnableUniverseChatTabs() and a1.RBXGlobal ~= nil
    local v3 = (if not v1 then 0 else 1) + 1

    return v3 + (if not v2 then 0 else 1)
end

local function removeTabAndReorder(a1, a2) -- Line: 137; upvalues: Dictionary (val); types: a1: table, a2: table
    local TabIndex, join, v1

    if a2 == nil then
        return a1
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a1

    for i, j in a1, v3, v4 do
        if i ~= v5.Name then
            TabIndex = j.TabIndex < v5.TabIndex and j.TabIndex or j.TabIndex - 1
            join = Dictionary.join
            v1 = {}
            v1[i] = (Dictionary.set(v6[i], "TabIndex", TabIndex))
            v2 = join(v2, v1)
        end
    end

    return v2
end

local function removeChannelTab(a1, a2)
    -- Line: 161
    -- upvalues: removeTabAndReorder (val), FFlagExpChatGlobalTabDefault (val), getDefaultTabName (val)
    -- upvalues: Dictionary (val), isUserSelectedTabTracked (val)
    -- types: a1: table, a2: string
    local v1
    local v2 = a1.allChannelTabs[a2]

    if v2 == nil then
        return a1
    end

    local v3 = removeTabAndReorder(a1.allChannelTabs, v2)
    local selectedTabName = if v2.Name ~= a1.selectedTabName then
        a1.selectedTabName
    else
        if not FFlagExpChatGlobalTabDefault then
            if not v3.RBXGeneral then nil else "RBXGeneral"
        else
            getDefaultTabName(v3)
    local v4 = selectedTabName and v3[selectedTabName]
    local v5 = {}

    if not v4 then
        v1 = v3
    else
        local join = Dictionary.join
        local v6 = {}
        v6[selectedTabName] = (Dictionary.join(
            v3[selectedTabName],
            {HasUnreadMessages = false}
        ))
        v1 = join(v3, v6)
    end

    v5.allChannelTabs = v1
    v5.selectedTabName = selectedTabName
    v5.channelTabsConfigurationEnabled = a1.channelTabsConfigurationEnabled
    v5.hasUserSelectedTab = if not isUserSelectedTabTracked() then nil else a1.hasUserSelectedTab

    return v5
end

local function onChannelRemoved(a1, a2)
    -- Line: 189
    -- upvalues: removeChannelTab (val)
    -- types: a1: table, a2: userdata
    return (removeChannelTab(a1, a2.Name))
end

local function handleIncomingMessageReceived(a1, a2)
    -- Line: 193
    -- upvalues: u28 (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    -- upvalues: GetFFlagExpChatSuppressWelcomeMessageTabUnread (val), shouldSuppressUnreadForTabMetadata (val)
    -- upvalues: Dictionary (val)
    -- types: a1: table
    u28:trace("IncomingMessageReceived dispatched")

    local channelNameOverride = nil

    if not GetFFlagTextChatEnableUniverseChatTabs() then
        if a2.textChatMessage.TextChannel then
            channelNameOverride = a2.textChatMessage.TextChannel.Name

            if a2.textChatMessage.TextChannel.Name == "RBXSystem" then
                channelNameOverride = "RBXGeneral"
            end
        end
    elseif a2.channelNameOverride then
        channelNameOverride = a2.channelNameOverride
    elseif a2.textChatMessage.TextChannel then
        channelNameOverride = a2.textChatMessage.TextChannel.Name

        if a2.textChatMessage.TextChannel.Name == "RBXSystem" then
            channelNameOverride = "RBXGeneral"
        end
    end

    local v1 = a1.allChannelTabs[channelNameOverride]

    if v1 == nil then
        return a1
    end

    if not a2.isSenderLocalPlayer and v1.Name ~= a1.selectedTabName then
        if GetFFlagExpChatSuppressWelcomeMessageTabUnread()
            and shouldSuppressUnreadForTabMetadata(a2.textChatMessage.Metadata) then
            return a1
        end

        local join = Dictionary.join
        local v2 = {}
        local join_2 = Dictionary.join
        local allChannelTabs = a1.allChannelTabs
        local v3 = {}
        v3[v1.Name] = (Dictionary.join(
            v1,
            {HasUnreadMessages = true}
        ))
        v2.allChannelTabs = join_2(allChannelTabs, v3)

        return join(a1, v2)
    end

    return a1
end

local function handleUniverseChatSystemMessageAdded(a1, a2)
    -- Line: 234
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), GetFFlagExpChatSuppressWelcomeMessageTabUnread (val)
    -- upvalues: shouldSuppressUnreadForTabMetadata (val), Dictionary (val)
    -- types: a1: table
    if not GetFFlagTextChatEnableUniverseChatTabs() then
        return a1
    end

    local v1 = a1.allChannelTabs[a2.channelNameOverride]

    if v1 == nil or v1.Name == a1.selectedTabName then
        return a1
    end

    if GetFFlagExpChatSuppressWelcomeMessageTabUnread()
        and shouldSuppressUnreadForTabMetadata(a2.metadata or "") then
        return a1
    end

    local join = Dictionary.join
    local v2 = {}
    local join_2 = Dictionary.join
    local allChannelTabs = a1.allChannelTabs
    local v3 = {}
    v3[v1.Name] = (Dictionary.join(
        v1,
        {HasUnreadMessages = true}
    ))
    v2.allChannelTabs = join_2(allChannelTabs, v3)

    return join(a1, v2)
end

local function pruneNonSpecialTabs(a1)
    -- Line: 267
    -- upvalues: FFlagExpChatGlobalTabDefault (val), Dictionary (val), isGlobalTabFirst (val), FriendsChatTabName (val)
    -- types: a1: table
    local v1 = {}

    if a1.RBXGeneral ~= nil then
        if not FFlagExpChatGlobalTabDefault then
            v1.RBXGeneral = Dictionary.set(a1.RBXGeneral, "TabIndex", 1)
        else
            v1.RBXGeneral = Dictionary.set(a1.RBXGeneral, "TabIndex", if not FFlagExpChatGlobalTabDefault then 1 else if not isGlobalTabFirst() then 1 else if not a1.RBXGlobal then 1 else 2)
        end
    end

    if a1.RBXGlobal ~= nil then
        if not FFlagExpChatGlobalTabDefault then
            local v2
            v1.RBXGlobal = Dictionary.set(a1.RBXGlobal, "TabIndex", if not v2 then 1 else 2)
        else
            v1.RBXGlobal = Dictionary.set(a1.RBXGlobal, "TabIndex", if not FFlagExpChatGlobalTabDefault then if not a1.RBXGeneral then 1 else 2 else if not isGlobalTabFirst() then if not a1.RBXGeneral then 1 else 2 else 1)
        end
    end

    if a1[FriendsChatTabName] ~= nil then
        v1[FriendsChatTabName] = a1[FriendsChatTabName]
    end

    return v1
end

local function isDefaultTabOnlyMode(a1)
    -- Line: 312
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatFriendsTabRequireDefaultChannels (val)
    -- types: a1: table
    return if GetFFlagTextChatEnableUniverseChatTabs() then
        not a1.channelTabsConfigurationEnabled
    else
        FFlagExpChatFriendsTabRequireDefaultChannels and not a1.channelTabsConfigurationEnabled
end

local function selectTextChannelTabByName(a1, a2, a3)
    -- Line: 317
    -- upvalues: FFlagExpChatGlobalTabDefault (val), isGlobalTabFirst (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FriendsChatTabName (val), Dictionary (val)
    -- upvalues: insertTabAndReorder (val), removeTabAndReorder (val)
    -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (val)
    -- types: a1: table, a2: string?, a3: boolean
    if a2 and a1.allChannelTabs[a2] then
        local v1 = a1.allChannelTabs[a2]
        local TabIndex = v1.TabIndex

        if a3 then
            if v1.Name ~= "RBXGeneral" then
                if not GetFFlagTextChatEnableUniverseChatTabs() or v1.Name ~= "RBXGlobal" then
                    local allChannelTabs_3 = a1.allChannelTabs
                    local v2 = allChannelTabs_3.RBXGeneral ~= nil
                    local v3 = GetFFlagTextChatEnableUniverseChatTabs()
                        and allChannelTabs_3.RBXGlobal ~= nil
                    local v4 = (if not v2 then 0 else 1) + (if not v3 then 0 else 1)
                    TabIndex = v4 + (if not (allChannelTabs_3[FriendsChatTabName] ~= nil) then 0 else 1)
                        + 1
                elseif not FFlagExpChatGlobalTabDefault then
                    TabIndex = if not a1.allChannelTabs.RBXGeneral then 1 else 2
                else
                    local allChannelTabs_2 = a1.allChannelTabs
                    TabIndex = if not FFlagExpChatGlobalTabDefault then
                        if not allChannelTabs_2.RBXGeneral then 1 else 2
                    else
                        if not isGlobalTabFirst() then
                            if not allChannelTabs_2.RBXGeneral then 1 else 2
                        else
                            1
                end
            elseif not FFlagExpChatGlobalTabDefault then
                TabIndex = 1
            else
                local allChannelTabs = a1.allChannelTabs
                TabIndex = if not FFlagExpChatGlobalTabDefault then
                    1
                else
                    if not isGlobalTabFirst() then 1 else if not allChannelTabs.RBXGlobal then 1 else 2
            end
        end

        return Dictionary.join(
            a1,
            {
                allChannelTabs = insertTabAndReorder(
                    removeTabAndReorder(a1.allChannelTabs, v1),
                    (Dictionary.join(
                        v1,
                        {HasUnreadMessages = false, TabIndex = TabIndex}
                    ))
                ),
                selectedTabName = v1.Name,
            }
        )
    end

    if if GetFFlagTextChatEnableUniverseChatTabs() then
        not a1.channelTabsConfigurationEnabled
    else
        FFlagExpChatFriendsTabRequireDefaultChannels and not a1.channelTabsConfigurationEnabled then
        return a1
    end

    return Dictionary.join(
        a1,
        {selectedTabName = a2}
    )
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[ChannelTabsConfigurationEnabled.name] = function(a1, a2)
    -- Line: 359
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), getFFlagExpChatFixChannelTabsMidExperienceToggle (val)
    -- upvalues: Dictionary (val), pruneNonSpecialTabs (val), FFlagExpChatGlobalTabDefault (val)
    -- upvalues: getDefaultTabName (val), isUserSelectedTabTracked (val)
    -- types: a1: table
    if not GetFFlagTextChatEnableUniverseChatTabs() then
        return a1
    end

    if getFFlagExpChatFixChannelTabsMidExperienceToggle() and not a2.enabled then
        local v1 = pruneNonSpecialTabs(a1.allChannelTabs)
        local selectedTabName = a1.selectedTabName

        if selectedTabName == nil or v1[selectedTabName] == nil then
            selectedTabName = if not FFlagExpChatGlobalTabDefault then
                if not v1.RBXGeneral then
                    if not v1.RBXGlobal then nil else "RBXGlobal"
                else
                    "RBXGeneral"
            else
                getDefaultTabName(v1) or (if not v1.RBXGlobal then nil else "RBXGlobal")
        end

        if selectedTabName and v1[selectedTabName] then
            local join = Dictionary.join
            local v2 = {}
            v2[selectedTabName] = (Dictionary.join(
                v1[selectedTabName],
                {HasUnreadMessages = false}
            ))
            v1 = join(v1, v2)
        end

        return {
            channelTabsConfigurationEnabled = false,
            allChannelTabs = v1,
            selectedTabName = selectedTabName,
            hasUserSelectedTab = if not isUserSelectedTabTracked() then nil else a1.hasUserSelectedTab,
        }
    end

    return Dictionary.join(
        a1,
        {channelTabsConfigurationEnabled = a2.enabled}
    )
end

v1[LocalTextChannelParticipantAdded.name] = function(a1, a2)
    -- Line: 400
    -- upvalues: u28 (val), shouldRenderTextChannelInDefaultWindow (val), getTextChannelDisplayMode (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatFriendsTabRequireDefaultChannels (val)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), isGlobalTabFirst (val), FriendsChatTabName (val)
    -- upvalues: insertTabAndReorder (val), canReplaceUserSelectedTab (val), Dictionary (val)
    -- types: a1: table
    local Name = a2.textChannel.Name
    u28:trace("LocalTextChannelParticipantAdded dispatched: {}", Name)

    if a1.allChannelTabs[Name] == nil and Name ~= "RBXSystem" then
        local v1

        if not shouldRenderTextChannelInDefaultWindow(a2.textChannel, getTextChannelDisplayMode()) then
            return a1
        end

        local v2 = if GetFFlagTextChatEnableUniverseChatTabs() then
            not a1.channelTabsConfigurationEnabled
        else
            FFlagExpChatFriendsTabRequireDefaultChannels and not a1.channelTabsConfigurationEnabled

        if v2 and Name ~= "RBXGeneral" then
            return a1
        end

        if Name ~= "RBXGeneral" then
            if not GetFFlagTextChatEnableUniverseChatTabs() or Name ~= "RBXGlobal" then
                local allChannelTabs_3 = a1.allChannelTabs
                local v3 = allChannelTabs_3.RBXGeneral ~= nil
                v1 = GetFFlagTextChatEnableUniverseChatTabs() and allChannelTabs_3.RBXGlobal ~= nil
                local v4 = (if not v3 then 0 else 1) + (if not v1 then 0 else 1)
                v2 = v4 + (if not (allChannelTabs_3[FriendsChatTabName] ~= nil) then 0 else 1) + 1
            elseif not FFlagExpChatGlobalTabDefault then
                v2 = if not a1.allChannelTabs.RBXGeneral then 1 else 2
            else
                local allChannelTabs_2 = a1.allChannelTabs
                v2 = if not FFlagExpChatGlobalTabDefault then
                    if not allChannelTabs_2.RBXGeneral then 1 else 2
                else
                    if not isGlobalTabFirst() then
                        if not allChannelTabs_2.RBXGeneral then 1 else 2
                    else
                        1
            end
        elseif not FFlagExpChatGlobalTabDefault then
            v2 = 1
        else
            local allChannelTabs = a1.allChannelTabs
            v2 = if not FFlagExpChatGlobalTabDefault then
                1
            else
                if not isGlobalTabFirst() then 1 else if not allChannelTabs.RBXGlobal then 1 else 2
        end

        local v5 = insertTabAndReorder(
            a1.allChannelTabs,
            {HasUnreadMessages = false, Name = Name, TabIndex = v2, Type = "TextChat"}
        )

        if not GetFFlagTextChatEnableUniverseChatTabs() then
            if Name == "RBXGeneral"
                and a1.selectedTabName == FriendsChatTabName
                and canReplaceUserSelectedTab(a1.hasUserSelectedTab) then
                return Dictionary.join(
                    a1,
                    {selectedTabName = "RBXGeneral", allChannelTabs = v5}
                )
            end

            return Dictionary.join(
                a1,
                {allChannelTabs = v5}
            )
        end

        local selectedTabName = a1.selectedTabName
        v1 = canReplaceUserSelectedTab(a1.hasUserSelectedTab)

        if not v1 or selectedTabName ~= "RBXGlobal" or Name ~= "RBXGeneral" then
            if v1 and selectedTabName == FriendsChatTabName then
                if Name == "RBXGeneral" or Name == "RBXGlobal" then
                    selectedTabName = Name
                end
            end
        elseif not FFlagExpChatGlobalTabDefault or not isGlobalTabFirst() then
            selectedTabName = "RBXGeneral"
        elseif v1 and selectedTabName == FriendsChatTabName then
            if Name == "RBXGeneral" or Name == "RBXGlobal" then
                selectedTabName = Name
            end
        end

        return Dictionary.join(
            a1,
            {allChannelTabs = v5, selectedTabName = selectedTabName}
        )
    end

    return a1
end

v1[LocalTextChannelParticipantRemoved.name] = function(a1, a2)
    -- Line: 483
    -- upvalues: u28 (val), removeChannelTab (val)
    -- types: a1: table
    u28:trace("LocalTextChannelParticipantRemoved dispatched: {}", a2.textChannel.Name)
    return (removeChannelTab(a1, a2.textChannel.Name))
end

v1[TextChannelRemoved.name] = function(a1, a2)
    -- Line: 491
    -- upvalues: u28 (val), removeChannelTab (val)
    -- types: a1: table
    u28:trace("TextChannelRemoved dispatched: {}", a2.textChannel.Name)
    return (removeChannelTab(a1, a2.textChannel.Name))
end

v1[TargetTextChannelPropertyChanged.name] = function(a1, a2)
    -- Line: 496
    -- upvalues: u28 (val), FFlagExpChatStickyTabs (val), Dictionary (val), selectTextChannelTabByName (val)
    -- types: a1: table
    u28:trace("TargetTextChannelPropertyChanged dispatched")

    local Name = if not a2.textChannel then nil else a2.textChannel.Name

    if not FFlagExpChatStickyTabs then
        return selectTextChannelTabByName(a1, Name, a2.shouldReorderTabs)
    end

    return selectTextChannelTabByName(
        if not a2.isUserInitiated then a1 else Dictionary.join(
            a1,
            {hasUserSelectedTab = true}
        ),
        Name,
        a2.shouldReorderTabs
    )
end

v1[TextChatChannelSelected.name] = function(a1, a2)
    -- Line: 513
    -- upvalues: u28 (val), isUserSelectedTabTracked (val), selectTextChannelTabByName (val), Dictionary (val)
    -- types: a1: table
    u28:trace("TextChatChannelSelected dispatched: {}", a2.channelName)

    if isUserSelectedTabTracked() then
        return selectTextChannelTabByName(
            Dictionary.join(
                a1,
                {hasUserSelectedTab = true}
            ),
            a2.channelName,
            a2.shouldReorderTabs
        )
    end

    return selectTextChannelTabByName(a1, a2.channelName, a2.shouldReorderTabs)
end

v1[IncomingMessageReceived.name] = handleIncomingMessageReceived
local v2 = if not FFlagExpChatUnreadTabIndicatorV2Window then nil else handleIncomingMessageReceived
v1[MarkChannelUnreadForIncomingMessage.name] = v2
v1[UniverseChatSystemMessageAdded.name] = handleUniverseChatSystemMessageAdded
v2 = if not FFlagExpChatUnreadTabIndicatorV2Window then nil else handleUniverseChatSystemMessageAdded
v1[MarkChannelUnreadForSystemMessage.name] = v2

v1[UniverseChatChannelAdded.name] = function(a1, a2)
    -- Line: 541
    -- upvalues: u28 (val), GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatGlobalTabDefault (val)
    -- upvalues: isGlobalTabFirst (val), insertTabAndReorder (val), getDefaultTabName (val), FriendsChatTabName (val)
    -- upvalues: canReplaceUserSelectedTab (val), Dictionary (val)
    -- types: a1: table
    local selectedTabName
    u28:trace("UniverseChatChannelAdded dispatched: {}", a2.channelName)

    if a1.allChannelTabs[a2.channelName] ~= nil then
        return a1
    end

    local tabIndex = a2.tabIndex

    if GetFFlagTextChatEnableUniverseChatTabs() and a2.channelName == "RBXGlobal" then
        if not FFlagExpChatGlobalTabDefault then
            tabIndex = if not a1.allChannelTabs.RBXGeneral then 1 else 2
        else
            local allChannelTabs = a1.allChannelTabs
            tabIndex = if not FFlagExpChatGlobalTabDefault then
                if not allChannelTabs.RBXGeneral then 1 else 2
            else
                if not isGlobalTabFirst() then if not allChannelTabs.RBXGeneral then 1 else 2 else 1
        end
    end

    local v1 = insertTabAndReorder(
        a1.allChannelTabs,
        {
            HasUnreadMessages = false,
            Name = a2.channelName,
            TabIndex = tabIndex,
            Type = "UniverseChat",
        }
    )

    if not GetFFlagTextChatEnableUniverseChatTabs() then
        selectedTabName = a1.selectedTabName or a2.channelName
    else
        selectedTabName = a1.selectedTabName

        if selectedTabName ~= nil then
            if not FFlagExpChatGlobalTabDefault
                or not isGlobalTabFirst()
                or a2.channelName ~= "RBXGlobal" then
                if selectedTabName == FriendsChatTabName
                    and canReplaceUserSelectedTab(a1.hasUserSelectedTab) then
                    selectedTabName = a2.channelName
                end
            elseif not a1.hasUserSelectedTab
                or selectedTabName == FriendsChatTabName
                    and canReplaceUserSelectedTab(a1.hasUserSelectedTab) then
                selectedTabName = a2.channelName
            end
        else
            selectedTabName = if not FFlagExpChatGlobalTabDefault then
                if not v1.RBXGeneral then a2.channelName else "RBXGeneral"
            else
                getDefaultTabName(v1) or a2.channelName
        end
    end

    return Dictionary.join(
        a1,
        {allChannelTabs = v1, selectedTabName = selectedTabName}
    )
end

v1[FriendsChatChannelAdded.name] = function(a1, a2)
    -- Line: 593
    -- upvalues: u28 (val), GetFFlagTextChatEnableUniverseChatTabs (val), insertTabAndReorder (val)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), getDefaultTabName (val), Dictionary (val)
    -- types: a1: table
    u28:trace("FriendsChatChannelAdded dispatched: {}", a2.channelName)

    if a1.allChannelTabs[a2.channelName] ~= nil then
        return a1
    end

    local v1 = {HasUnreadMessages = false, Type = "FriendsChat", Name = a2.channelName}
    local allChannelTabs = a1.allChannelTabs
    local v2 = allChannelTabs.RBXGeneral ~= nil
    local v3 = GetFFlagTextChatEnableUniverseChatTabs() and allChannelTabs.RBXGlobal ~= nil
    local v4 = (if not v2 then 0 else 1) + 1
    v1.TabIndex = v4 + (if not v3 then 0 else 1)
    local v5 = insertTabAndReorder(a1.allChannelTabs, v1)
    local selectedTabName = a1.selectedTabName

    if selectedTabName == nil then
        selectedTabName = if not FFlagExpChatGlobalTabDefault then
            if not v5.RBXGeneral then a2.channelName else "RBXGeneral"
        else
            getDefaultTabName(v5) or a2.channelName
    end

    return Dictionary.join(
        a1,
        {allChannelTabs = v5, selectedTabName = selectedTabName}
    )
end

v1[FriendsChatChannelRemoved.name] = function(a1, a2)
    -- Line: 621
    -- upvalues: u28 (val), removeChannelTab (val)
    -- types: a1: table
    u28:trace("FriendsChatChannelRemoved dispatched: {}", a2.channelName)
    return (removeChannelTab(a1, a2.channelName))
end

v1[FriendsChatChannelSelected.name] = function(a1, a2)
    -- Line: 626
    -- upvalues: u28 (val), FFlagExpChatStickyTabs (val), Dictionary (val)
    -- types: a1: table
    u28:trace("FriendsChatChannelSelected dispatched: {}", a2.channelName)

    if FFlagExpChatStickyTabs then
        return Dictionary.join(
            a1,
            {hasUserSelectedTab = true, selectedTabName = a2.channelName}
        )
    end

    return Dictionary.join(
        a1,
        {selectedTabName = a2.channelName}
    )
end

v1[SetChannelUnreadStatus.name] = function(a1, a2) -- Line: 640; upvalues: Dictionary (val); types: a1: table
    local v1 = a1.allChannelTabs[a2.channelName]

    if v1 == nil then
        return a1
    end

    local join = Dictionary.join
    local v2 = {}
    local join_2 = Dictionary.join
    local allChannelTabs = a1.allChannelTabs
    local v3 = {}
    v3[a2.channelName] = (Dictionary.join(
        v1,
        {HasUnreadMessages = a2.hasUnreadMessages}
    ))
    v2.allChannelTabs = join_2(allChannelTabs, v3)

    return join(a1, v2)
end

v1[UniverseChatChannelSelected.name] = function(a1, a2)
    -- Line: 655
    -- upvalues: u28 (val), isUserSelectedTabTracked (val), Dictionary (val)
    -- types: a1: table
    u28:trace("UniverseChatChannelSelected dispatched: {}", a2.channelName)

    local v1 = a1.allChannelTabs[a2.channelName]

    if v1 == nil then
        if isUserSelectedTabTracked() then
            return Dictionary.join(
                a1,
                {
                    selectedTabName = a2.channelName,
                    hasUserSelectedTab = if not a2.isUserInitiated then nil else true,
                }
            )
        end

        return Dictionary.join(
            a1,
            {selectedTabName = a2.channelName}
        )
    end

    local join_3 = Dictionary.join
    local v2 = {}
    local join_4 = Dictionary.join
    local allChannelTabs = a1.allChannelTabs
    local v3 = {}
    v3[a2.channelName] = (Dictionary.join(
        v1,
        {HasUnreadMessages = false}
    ))
    v2.allChannelTabs = join_4(allChannelTabs, v3)
    v2.selectedTabName = a2.channelName
    v2.hasUserSelectedTab = if not isUserSelectedTabTracked() then
        nil
    else
        if not a2.isUserInitiated then nil else true

    return join_3(a1, v2)
end

return createReducer(
    {channelTabsConfigurationEnabled = false, hasUserSelectedTab = false, allChannelTabs = {}},
    v1
)