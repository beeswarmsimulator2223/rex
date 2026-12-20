-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChannelTabsStore.createChannelTabsStore
-- Decompile time: 27.17 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local tutils = require(Parent.tutils)
local ExpChatShared = require(Parent.ExpChatShared)
local shouldRenderTextChannelInDefaultWindow = ExpChatShared.shouldRenderTextChannelInDefaultWindow
local getTextChannelDisplayMode = ExpChatShared.getTextChannelDisplayMode
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local shouldSuppressUnreadForTabMetadata = require(ExpChat.shouldSuppressUnreadForTabMetadata)
local SharedFlags = require(Parent.SharedFlags)
local getFFlagExpChatFixChannelTabsMidExperienceToggle = require(ExpChat.Flags.getFFlagExpChatFixChannelTabsMidExperienceToggle)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local GetFFlagExpChatSuppressWelcomeMessageTabUnread = ExpChatShared.Flags.GetFFlagExpChatSuppressWelcomeMessageTabUnread
local FFlagExpChatFriendsTabRequireDefaultChannels = SharedFlags.FFlagExpChatFriendsTabRequireDefaultChannels
local isGlobalTabFirst = require(ExpChat.isGlobalTabFirst)
local getDefaultTabName = require(ExpChat.getDefaultTabName)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FFlagExpChatStickyTabs = SharedFlags.FFlagExpChatStickyTabs
local isUserSelectedTabTracked = require(ExpChat.isUserSelectedTabTracked)
local canReplaceUserSelectedTab = require(ExpChat.canReplaceUserSelectedTab)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local getFixedTabPriority = nil

local function reorderTabs(a1) -- Line: 89; upvalues: getFixedTabPriority (ref); types: a1: table
    local v1 = table.clone(a1)
    local v2 = {}

    for k, v in pairs(v1) do
        table.insert(v2, v)
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 97; upvalues: getFixedTabPriority (upval)
            local v1 = getFixedTabPriority(a1.name)
            local v2 = getFixedTabPriority(a2.name)

            if v1 and v2 then
                return v1 < v2
            end

            if v1 then
                return true
            end

            if v2 then
                return false
            end

            return a1.tabIndex < a2.tabIndex
        end
    )

    for i, i2 in ipairs(v2) do
        v1[i2.name] = {
            type = i2.type,
            name = i2.name,
            tabIndex = i,
            HasUnreadMessages = i2.HasUnreadMessages,
        }
    end

    return v1
end

local function insertTabAndReorder(a1, a2) -- Line: 124; upvalues: reorderTabs (val); types: a1: table, a2: table
    local v1 = table.clone(a1)
    v1[a2.name] = a2

    return (reorderTabs(v1))
end

local function removeTabAndReorder(a1, a2) -- Line: 134; upvalues: reorderTabs (val); types: a1: table, a2: table
    local v1 = table.clone(a1)
    v1[a2.name] = nil

    return (reorderTabs(v1))
end

function getFixedTabPriority(a1)
    -- Line: 147
    -- upvalues: FFlagExpChatGlobalTabDefault (val), isGlobalTabFirst (val), FriendsChatTabName (val)
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val)
    -- types: a1: string?
    if FFlagExpChatGlobalTabDefault and isGlobalTabFirst() then
        if a1 == "RBXGlobal" then
            return 1
        end

        if a1 == "RBXGeneral" then
            return 2
        end

        if a1 == FriendsChatTabName then
            return 3
        end

        return nil
    end

    if a1 == "RBXGeneral" then
        return 1
    end

    if a1 == "RBXGlobal" and GetFFlagTextChatEnableUniverseChatTabs() then
        return 2
    end

    if a1 == FriendsChatTabName then
        return 3
    end

    return nil
end

local function pruneNonSpecialTabs(a1)
    -- Line: 174
    -- upvalues: getFixedTabPriority (ref), reorderTabs (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        if getFixedTabPriority(i) ~= nil then
            v1[i] = j
        end
    end

    return (reorderTabs(v1))
end

local function isDefaultTabOnlyMode(a1)
    -- Line: 191
    -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (val), FFlagExpChatFriendsTabRequireDefaultChannels (val)
    -- types: a1: table
    return if GetFFlagTextChatEnableUniverseChatTabs() then
        not a1.channelTabsConfigurationEnabled
    else
        FFlagExpChatFriendsTabRequireDefaultChannels and not a1.channelTabsConfigurationEnabled
end

local function markTabUnread(a1, a2) -- Line: 196; types: a1: table, a2: string
    local v1 = a1.allChannelTabs[a2]

    if v1 ~= nil and not v1.HasUnreadMessages and a2 ~= a1.selectedTabName then
        local v2 = table.clone(a1)
        v2.allChannelTabs = table.clone(a1.allChannelTabs)
        local v3 = table.clone(v1)
        v3.HasUnreadMessages = true
        v2.allChannelTabs[a2] = v3

        return v2
    end

    return a1
end

local function isTargetChannelNoOp(a1, a2, a3, a4)
    -- Line: 210
    -- upvalues: isUserSelectedTabTracked (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (val), getFixedTabPriority (ref)
    -- types: a1: table, a2: string?, a3: boolean, a4: boolean?
    local v1

    if isUserSelectedTabTracked() and a4 and not a1.hasUserSelectedTab then
        return false
    end

    local v2 = if not a2 then nil else a1.allChannelTabs[a2]

    if v2 then
        v1 = not a3

        if v1 then
            v1 = false

            if a1.selectedTabName == a2 then
                v1 = true

                if v2.type ~= "FriendsChat" then
                    v1 = not v2.HasUnreadMessages
                end
            end
        end

        return v1
    end

    v1 = true

    if a2 ~= nil then
        if not (if GetFFlagTextChatEnableUniverseChatTabs() then
            not a1.channelTabsConfigurationEnabled
        else
            FFlagExpChatFriendsTabRequireDefaultChannels and not a1.channelTabsConfigurationEnabled) then
            v1 = a1.selectedTabName == a2
        else
            v1 = true

            if getFixedTabPriority(a2) ~= nil then
                v1 = a1.selectedTabName == a2
            end
        end
    end

    return v1
end

return function()
    -- Line: 232
    -- upvalues: createSignal (val), createComputed (val), tutils (val), GetFFlagTextChatEnableUniverseChatTabs (val)
    -- upvalues: GetFFlagExpChatSuppressWelcomeMessageTabUnread (val), shouldSuppressUnreadForTabMetadata (val)
    -- upvalues: markTabUnread (val), isTargetChannelNoOp (val), isUserSelectedTabTracked (val), reorderTabs (val)
    -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (val), getFixedTabPriority (ref)
    -- upvalues: FFlagExpChatGlobalTabDefault (val), getDefaultTabName (val), canReplaceUserSelectedTab (val)
    -- upvalues: isGlobalTabFirst (val), FFlagExpChatStickyTabs (val), shouldRenderTextChannelInDefaultWindow (val)
    -- upvalues: getTextChannelDisplayMode (val), getFFlagExpChatFixChannelTabsMidExperienceToggle (val)
    -- upvalues: pruneNonSpecialTabs (val)
    local u4, u5 = createSignal({channelTabsConfigurationEnabled = false, hasUserSelectedTab = false, allChannelTabs = {}})
    local u6 = nil

    return {
        getChannelTabsState = u4,
        getSelectedTabName = createComputed(function(a1) -- Line: 244; upvalues: u4 (val)
            return u4(a1).selectedTabName
        end),
        getUnreadChannels = createComputed(
            function(a1) -- Line: 249; upvalues: u4 (val)
                local v1 = {}

                for k, v in pairs((u4(a1)).allChannelTabs) do
                    if v.HasUnreadMessages then
                        v1[k] = true
                    end
                end

                return v1
            end,
            tutils.deepEqual
        ),
        handleIncomingOrOutgoingMessage = function(a1, a2, a3)
            -- Line: 262
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: GetFFlagExpChatSuppressWelcomeMessageTabUnread (upval)
            -- upvalues: shouldSuppressUnreadForTabMetadata (upval), u5 (val), markTabUnread (upval)
            -- types: a1: userdata, a2: boolean, a3: string?
            if not GetFFlagTextChatEnableUniverseChatTabs() and not a1.TextChannel then
                return
            end

            if a2 then
                return
            end

            if GetFFlagExpChatSuppressWelcomeMessageTabUnread()
                and shouldSuppressUnreadForTabMetadata(a1.Metadata) then
                return
            end

            local Name = nil

            if GetFFlagTextChatEnableUniverseChatTabs() then
                if a3 then
                    Name = a3
                elseif not a1.TextChannel then
                    return
                else
                    Name = a1.TextChannel.Name
                end
            end

            u5(function(a1_2)
                -- Line: 291
                -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval), a1 (val), Name (ref), markTabUnread (upval)
                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    local TextChannel = a1.TextChannel

                    if TextChannel == nil then
                        return a1_2
                    end

                    Name = TextChannel.Name
                end

                if Name == "RBXSystem" then
                    Name = "RBXGeneral"
                end

                return (markTabUnread(a1_2, Name))
            end)
        end,
        setSelectedTab = function(a1) -- Line: 332; upvalues: u5 (val); types: a1: string
            u5(function(a1_2) -- Line: 333; upvalues: a1 (val)
                local v1, v2
                local v3 = a1_2.allChannelTabs[a1]

                if a1_2.selectedTabName ~= a1 then
                    v1 = table.clone(a1_2)
                    v1.selectedTabName = a1

                    if v1.allChannelTabs[a1] then
                        v1.allChannelTabs = table.clone(v1.allChannelTabs)
                        v2 = table.clone(v1.allChannelTabs[a1])
                        v2.HasUnreadMessages = false
                        v1.allChannelTabs[a1] = v2
                    end

                    return v1
                end

                if v3 ~= nil and v3.HasUnreadMessages then
                    v1 = table.clone(a1_2)
                    v1.selectedTabName = a1

                    if v1.allChannelTabs[a1] then
                        v1.allChannelTabs = table.clone(v1.allChannelTabs)
                        v2 = table.clone(v1.allChannelTabs[a1])
                        v2.HasUnreadMessages = false
                        v1.allChannelTabs[a1] = v2
                    end

                    return v1
                end

                return a1_2
            end)
        end,
        setTargetChannel = function(a1, a2, a3)
            -- Line: 353
            -- upvalues: u5 (val), isTargetChannelNoOp (upval), isUserSelectedTabTracked (upval), reorderTabs (upval)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), getFixedTabPriority (upval)
            -- types: a1: string?, a2: boolean, a3: boolean?
            u5(function(a1_2)
                -- Line: 354
                -- upvalues: isTargetChannelNoOp (upval), a1 (val), a2 (val), a3 (val), isUserSelectedTabTracked (upval)
                -- upvalues: reorderTabs (upval), GetFFlagTextChatEnableUniverseChatTabs (upval)
                -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), getFixedTabPriority (upval)
                if isTargetChannelNoOp(a1_2, a1, a2, a3) then
                    return a1_2
                end

                local v1 = table.clone(a1_2)

                if isUserSelectedTabTracked() and a3 then
                    v1.hasUserSelectedTab = true
                end

                if a1 and v1.allChannelTabs[a1] then
                    local v2 = v1.allChannelTabs[a1]
                    local v3 = {
                        type = v2.type,
                        name = v2.name,
                        tabIndex = if not a2 then v2.tabIndex else 0,
                        HasUnreadMessages = if v2.type ~= "FriendsChat" then false else v2.HasUnreadMessages,
                    }
                    local v4 = table.clone(v1.allChannelTabs)
                    v4[v3.name] = v3
                    v1.allChannelTabs = reorderTabs(v4)
                    v1.selectedTabName = v2.name

                    return v1
                end

                if a1 == nil then
                    return v1
                end

                if (if GetFFlagTextChatEnableUniverseChatTabs() then
                        not v1.channelTabsConfigurationEnabled
                    else
                        FFlagExpChatFriendsTabRequireDefaultChannels
                            and not v1.channelTabsConfigurationEnabled)
                    and getFixedTabPriority(a1) == nil then
                    return v1
                end

                v1.selectedTabName = a1

                return v1
            end)
        end,
        addChannelTab = function(a1, a2)
            -- Line: 404
            -- upvalues: u5 (val), GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), reorderTabs (upval)
            -- upvalues: getFixedTabPriority (upval), FFlagExpChatGlobalTabDefault (upval), getDefaultTabName (upval)
            -- upvalues: canReplaceUserSelectedTab (upval), isGlobalTabFirst (upval), FFlagExpChatStickyTabs (upval)
            -- upvalues: u6 (ref), u4 (val)
            -- types: a2: number?
            local name = a1.name
            u5(function(a1_2)
                -- Line: 407
                -- upvalues: name (val), a1 (val), GetFFlagTextChatEnableUniverseChatTabs (upval)
                -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), a2 (val), reorderTabs (upval)
                -- upvalues: getFixedTabPriority (upval), FFlagExpChatGlobalTabDefault (upval)
                -- upvalues: getDefaultTabName (upval), canReplaceUserSelectedTab (upval), isGlobalTabFirst (upval)
                local v1

                if a1_2.allChannelTabs[name] ~= nil then
                    return a1_2
                end

                if a1.type == "TextChat"
                    and name ~= "RBXGeneral"
                    and (if GetFFlagTextChatEnableUniverseChatTabs() then
                        not a1_2.channelTabsConfigurationEnabled
                    else
                        FFlagExpChatFriendsTabRequireDefaultChannels
                            and not a1_2.channelTabsConfigurationEnabled) then
                    return a1_2
                end

                local v2 = table.clone(a1_2)
                local allChannelTabs = v2.allChannelTabs

                if a2 ~= nil then
                    local v3
                    v1 = {}

                    for i, j in v2.allChannelTabs do
                        if not (a2 <= j.tabIndex) then
                            v1[i] = j
                        else
                            v3 = table.clone(j)
                            v3.tabIndex = j.tabIndex + 1
                            v1[i] = v3
                        end
                    end

                    allChannelTabs = v1
                end

                local v4 = {
                    HasUnreadMessages = false,
                    type = a1.type,
                    name = name,
                    tabIndex = a2 or 0,
                }
                local v5 = table.clone(allChannelTabs)
                v5[v4.name] = v4
                v2.allChannelTabs = reorderTabs(v5)
                v1 = getFixedTabPriority(name)
                local v6 = getFixedTabPriority(v2.selectedTabName)

                if v2.selectedTabName == nil then
                    if a1.type == "TextChat" then
                        return v2
                    end

                    if not FFlagExpChatGlobalTabDefault then
                        v2.selectedTabName = if not v2.allChannelTabs.RBXGeneral then
                            name
                        else
                            "RBXGeneral"
                        return v2
                    end

                    v4 = getDefaultTabName(v2.allChannelTabs) or name
                    v2.selectedTabName = v4

                    return v2
                end

                if v1 ~= nil
                    and v1 < (v6 or (1 / 0))
                    and v6 ~= nil
                    and canReplaceUserSelectedTab(v2.hasUserSelectedTab) then
                    if not FFlagExpChatGlobalTabDefault
                        or not isGlobalTabFirst()
                        or name ~= "RBXGlobal"
                        or not v2.hasUserSelectedTab then
                        v2.selectedTabName = name
                    end
                end

                return v2
            end)

            if FFlagExpChatStickyTabs and u6 and u4(false).allChannelTabs[name] then
                u6(name)
            end
        end,
        handleLocalTextChannelParticipantAdded = function(a1)
            -- Line: 497
            -- upvalues: shouldRenderTextChannelInDefaultWindow (upval), getTextChannelDisplayMode (upval), u5 (val)
            -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), reorderTabs (upval)
            -- upvalues: getFixedTabPriority (upval), FFlagExpChatGlobalTabDefault (upval), getDefaultTabName (upval)
            -- upvalues: canReplaceUserSelectedTab (upval), isGlobalTabFirst (upval), FFlagExpChatStickyTabs (upval)
            -- upvalues: u6 (ref), u4 (val)
            -- types: a1: userdata
            if a1.Name == "RBXSystem"
                or not shouldRenderTextChannelInDefaultWindow(a1, getTextChannelDisplayMode()) then
                return
            end

            local u7 = {type = "TextChat", name = a1.Name}
            local name = u7.name
            local u11 = nil

            u5(function(a1)
                -- Line: 407
                -- upvalues: name (val), u7 (val), GetFFlagTextChatEnableUniverseChatTabs (upval)
                -- upvalues: FFlagExpChatFriendsTabRequireDefaultChannels (upval), u11 (val), reorderTabs (upval)
                -- upvalues: getFixedTabPriority (upval), FFlagExpChatGlobalTabDefault (upval)
                -- upvalues: getDefaultTabName (upval), canReplaceUserSelectedTab (upval), isGlobalTabFirst (upval)
                local v1

                if a1.allChannelTabs[name] ~= nil then
                    return a1
                end

                if u7.type == "TextChat"
                    and name ~= "RBXGeneral"
                    and (if GetFFlagTextChatEnableUniverseChatTabs() then
                        not a1.channelTabsConfigurationEnabled
                    else
                        FFlagExpChatFriendsTabRequireDefaultChannels
                            and not a1.channelTabsConfigurationEnabled) then
                    return a1
                end

                local v2 = table.clone(a1)
                local allChannelTabs = v2.allChannelTabs

                if u11 ~= nil then
                    local v3
                    v1 = {}

                    for i, j in v2.allChannelTabs do
                        if not (u11 <= j.tabIndex) then
                            v1[i] = j
                        else
                            v3 = table.clone(j)
                            v3.tabIndex = j.tabIndex + 1
                            v1[i] = v3
                        end
                    end

                    allChannelTabs = v1
                end

                local v4 = {
                    HasUnreadMessages = false,
                    type = u7.type,
                    name = name,
                    tabIndex = u11 or 0,
                }
                local v5 = table.clone(allChannelTabs)
                v5[v4.name] = v4
                v2.allChannelTabs = reorderTabs(v5)
                v1 = getFixedTabPriority(name)
                local v6 = getFixedTabPriority(v2.selectedTabName)

                if v2.selectedTabName == nil then
                    if u7.type == "TextChat" then
                        return v2
                    end

                    if not FFlagExpChatGlobalTabDefault then
                        v2.selectedTabName = if not v2.allChannelTabs.RBXGeneral then
                            name
                        else
                            "RBXGeneral"
                        return v2
                    end

                    v4 = getDefaultTabName(v2.allChannelTabs) or name
                    v2.selectedTabName = v4

                    return v2
                end

                if v1 ~= nil
                    and v1 < (v6 or (1 / 0))
                    and v6 ~= nil
                    and canReplaceUserSelectedTab(v2.hasUserSelectedTab) then
                    if not FFlagExpChatGlobalTabDefault
                        or not isGlobalTabFirst()
                        or name ~= "RBXGlobal"
                        or not v2.hasUserSelectedTab then
                        v2.selectedTabName = name
                    end
                end

                return v2
            end)

            if FFlagExpChatStickyTabs and u6 and u4(false).allChannelTabs[name] then
                u6(name)
            end
        end,
        handleChannelRemoved = function(a1)
            -- Line: 509
            -- upvalues: u5 (val), reorderTabs (upval), FFlagExpChatGlobalTabDefault (upval), getDefaultTabName (upval)
            -- types: a1: string
            u5(function(a1_2)
                -- Line: 510
                -- upvalues: a1 (val), reorderTabs (upval), FFlagExpChatGlobalTabDefault (upval)
                -- upvalues: getDefaultTabName (upval)
                local v1 = a1_2.allChannelTabs[a1]

                if v1 == nil then
                    return a1_2
                end

                local v2 = table.clone(a1_2)
                local v3 = table.clone(v2.allChannelTabs)
                v3[v1.name] = nil
                v2.allChannelTabs = reorderTabs(v3)

                if v1.name == v2.selectedTabName then
                    if not FFlagExpChatGlobalTabDefault then
                        v2.selectedTabName = if not v2.allChannelTabs.RBXGeneral then
                            nil
                        else
                            "RBXGeneral"
                    else
                        v2.selectedTabName = getDefaultTabName(v2.allChannelTabs)
                    end
                end

                if v2.selectedTabName and v2.allChannelTabs[v2.selectedTabName] then
                    v2.allChannelTabs = table.clone(v2.allChannelTabs)
                    local v4 = table.clone(v2.allChannelTabs[v2.selectedTabName])
                    v4.HasUnreadMessages = false
                    v2.allChannelTabs[v2.selectedTabName] = v4
                end

                return v2
            end)
        end,
        markChannelUnread = function(a1) -- Line: 310; upvalues: u5 (val), markTabUnread (upval); types: a1: string
            u5(function(a1_2) -- Line: 311; upvalues: markTabUnread (upval), a1 (val)
                return (markTabUnread(a1_2, a1))
            end)
        end,
        setChannelUnreadStatus = function(a1, a2) -- Line: 316; upvalues: u5 (val); types: a1: string, a2: boolean
            u5(function(a1_2) -- Line: 317; upvalues: a1 (val), a2 (val)
                local v1 = a1_2.allChannelTabs[a1]

                if v1 ~= nil and v1.HasUnreadMessages ~= a2 then
                    local v2 = table.clone(a1_2)
                    v2.allChannelTabs = table.clone(v2.allChannelTabs)
                    local v3 = table.clone(v2.allChannelTabs[a1])
                    v3.HasUnreadMessages = a2
                    v2.allChannelTabs[a1] = v3

                    return v2
                end

                return a1_2
            end)
        end,
        setChannelTabsConfigurationEnabled = function(a1)
            -- Line: 541
            -- upvalues: u5 (val), GetFFlagTextChatEnableUniverseChatTabs (upval)
            -- upvalues: getFFlagExpChatFixChannelTabsMidExperienceToggle (upval), pruneNonSpecialTabs (upval)
            -- upvalues: FFlagExpChatGlobalTabDefault (upval), getDefaultTabName (upval)
            -- types: a1: boolean
            u5(function(a1_2)
                -- Line: 542
                -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval)
                -- upvalues: getFFlagExpChatFixChannelTabsMidExperienceToggle (upval), a1 (val)
                -- upvalues: pruneNonSpecialTabs (upval), FFlagExpChatGlobalTabDefault (upval)
                -- upvalues: getDefaultTabName (upval)
                local v1

                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    return a1_2
                end

                if getFFlagExpChatFixChannelTabsMidExperienceToggle() and not a1 then
                    v1 = pruneNonSpecialTabs(a1_2.allChannelTabs)
                    local selectedTabName = a1_2.selectedTabName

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
                        v1[selectedTabName].HasUnreadMessages = false
                    end

                    return {
                        channelTabsConfigurationEnabled = false,
                        allChannelTabs = v1,
                        selectedTabName = selectedTabName,
                        hasUserSelectedTab = a1_2.hasUserSelectedTab,
                    }
                end

                v1 = table.clone(a1_2)
                v1.channelTabsConfigurationEnabled = a1

                return v1
            end)
        end,
        setOnChannelTabAdded = function(a1) -- Line: 493; upvalues: u6 (ref); types: a1: function?
            u6 = a1
        end,
    }
end