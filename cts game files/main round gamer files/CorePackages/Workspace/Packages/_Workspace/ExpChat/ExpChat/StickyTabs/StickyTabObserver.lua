-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.StickyTabs.StickyTabObserver
-- Decompile time: 24.94 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local TextChatService = game:GetService("TextChatService")
local Signals = require(Parent.Signals)
local ExpChatShared = require(Parent.ExpChatShared)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local perUserAppStorage = require(Parent.ExpChatShared.perUserAppStorage)
local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)

require(script.Parent.StickyTabsStore)

local selectTabByType = require(ExpChat.TabNavigation.selectTabByType)
local hasUserSelectedTab = require(ExpChat.mountClientApp.helpers.hasUserSelectedTab)
local StickyTabCounters = require(script.Parent.StickyTabCounters)
local FFlagGlobalTextChatAddPlaySessionField = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)
local u62 = table.clone(ExpChatShared.Analytics.DefaultStandardizedFields)

table.insert(u62, Enum.TelemetryStandardizedField.AddPlaceInstanceId)

if FFlagGlobalTextChatAddPlaySessionField then
    table.insert(u62, Enum.TelemetryStandardizedField.AddPlaySessionId)
end

local u76 = game:DefineFastInt("ExpChatStickyTabTimeLimitSeconds", 10)
local u77 = {}
local u78 = nil
local u79 = nil
local u80 = nil
local u81 = nil
local u82 = nil
local u83 = nil
local u84 = nil
local u85 = 0

local function isCustomChannel(a1) -- Line: 71; upvalues: FriendsChatTabName (val); types: a1: string
    local v1 = false

    if a1 ~= "RBXGeneral" then
        v1 = false

        if a1 ~= "RBXGlobal" then
            v1 = a1 ~= FriendsChatTabName
        end
    end

    return v1
end

local function save(a1)
    -- Line: 75
    -- upvalues: isStickyTabRestoreEnabled (val), perUserAppStorage (val)
    -- types: a1: string
    if not isStickyTabRestoreEnabled() then
        return
    end

    local GameId = game.GameId
    perUserAppStorage.updateEntry(
        "ExpChatStickyTab",
        function(a1_2) -- Line: 80; upvalues: a1 (val), GameId (val); types: a1_2: table
            if a1_2.tabName == a1 and a1_2.experienceId == GameId then
                return nil
            end

            return {tabName = a1, experienceId = GameId}
        end
    )
end

local function getTabType(a1) -- Line: 88; upvalues: FriendsChatTabName (val); types: a1: string
    if a1 == "RBXGlobal" then
        return "UniverseChat"
    end

    if a1 == FriendsChatTabName then
        return "FriendsChat"
    end

    return "TextChat"
end

local function getAllChannelTabs(a1)
    -- Line: 97
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    if FFlagExpChatUseChannelTabsStore then
        return GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs
    end

    return a1:getState().ChannelTabs.allChannelTabs
end

local function getSelectedTabName(a1)
    -- Line: 104
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val)
    if FFlagExpChatUseChannelTabsStore then
        return GetChannelTabsStore(false).getSelectedTabName(false)
    end

    return a1:getState().ChannelTabs.selectedTabName
end

local function readStickyTab() -- Line: 112; upvalues: perUserAppStorage (val), FriendsChatTabName (val)
    local ExpChatStickyTab = perUserAppStorage.getEntry("ExpChatStickyTab")

    if type(ExpChatStickyTab) ~= "table" then
        return nil
    end

    local tabName = ExpChatStickyTab.tabName

    if type(tabName) ~= "string" then
        return nil
    end

    local v1 = false

    if tabName ~= "RBXGeneral" then
        v1 = false

        if tabName ~= "RBXGlobal" then
            v1 = tabName ~= FriendsChatTabName
        end
    end

    if v1 then
        v1 = ExpChatStickyTab.experienceId ~= game.GameId
    end

    return {tabName = tabName, status = if not v1 then "pending" else "other_experience"}
end

local function isStickyTabPending(a1) -- Line: 125; upvalues: u81 (ref); types: a1: string?
    local v1 = false

    if u81 ~= nil then
        v1 = false

        if u81.status == "pending" then
            v1 = true

            if a1 ~= nil then
                v1 = u81.tabName == a1
            end
        end
    end

    return v1
end

local function isStickyTabRestored() -- Line: 129; upvalues: u81 (ref)
    local v1 = false

    if u81 ~= nil then
        v1 = true

        if u81.status ~= "switched" then
            v1 = u81.status == "already_on_tab"
        end
    end

    return v1
end

local function handleStickyTabEvent(a1, a2)
    -- Line: 134
    -- upvalues: StickyTabCounters (val), u81 (ref), u78 (ref), selectTabByType (val), FriendsChatTabName (val)
    -- types: a1: string
    StickyTabCounters.reportRestored(a1, a2)

    u81 = {tabName = a1, status = a2}
    local u8 = u78

    if u8 then
        local v1 = false

        if u81 ~= nil then
            v1 = true

            if u81.status ~= "switched" then
                v1 = u81.status == "already_on_tab"
            end
        end

        if v1 then
            local v2 = {
                shouldReorderTabs = false,
                channelName = a1,
                tabType = if a1 ~= "RBXGlobal" then
                    if a1 ~= FriendsChatTabName then "TextChat" else "FriendsChat"
                else
                    "UniverseChat",
                textChannel = u8:getState().TextChannels.allTextChannels[a1],
            }
            selectTabByType(
                function(a1) -- Line: 142; upvalues: u8 (val)
                    return u8:dispatch(a1)
                end,
                v2
            )
        end
    end
end

local function reportStabilizedTab(a1)
    -- Line: 154
    -- upvalues: u83 (ref), TextChatService (val), u82 (ref), u81 (ref), ExpChatShared (val), u62 (val)
    -- types: a1: string?
    local v1 = u83

    if v1 == nil then
        return
    end

    u83 = nil

    if v1 ~= coroutine.running() then
        task.cancel(v1)
    end

    local ChannelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
    local Enabled = false

    if ChannelTabsConfiguration ~= nil then
        Enabled = ChannelTabsConfiguration.Enabled
    end

    ExpChatShared.Analytics:TelemetryLogEvent(
        ExpChatShared.Analytics.ExpChatTabStabilizedConfig,
        {
            intended_tab = (if not u82 then u82 else if Enabled then u82 else "RBXGeneral")
                or (if not u81 then
                    nil
                else
                    if u81.status == "other_experience" then nil else u81.tabName),
            stabilized_tab = a1,
        },
        u62
    )
end

local function handleStabilizedTabEvent(a1, a2)
    -- Line: 179
    -- upvalues: u78 (ref), u83 (ref), reportStabilizedTab (val), hasUserSelectedTab (val), u81 (ref), u84 (ref)
    -- upvalues: u82 (ref)
    -- types: a1: string?, a2: string
    local v1 = u78

    if u83 ~= nil and v1 ~= nil then
        if a2 == "timeLimit" then
            reportStabilizedTab(a1)
            return
        end

        if a1 == nil then
            return
        end

        if a2 == "start" and hasUserSelectedTab(v1) then
            reportStabilizedTab(a1)
            return
        end

        if a2 == "selected" then
            local v2 = false

            if u81 ~= nil then
                v2 = true

                if u81.status ~= "switched" then
                    v2 = u81.status == "already_on_tab"
                end
            end

            if not v2 and hasUserSelectedTab(v1) then
                reportStabilizedTab(u84)
                return
            end
        end

        u84 = a1

        if u82 and a1 == u82 then
            reportStabilizedTab(a1)
        end
    end
end

local function watchForTabChanges(a1)
    -- Line: 210
    -- upvalues: FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val), Signals (val)
    -- upvalues: isStickyTabRestoreEnabled (val), perUserAppStorage (val), u78 (ref), u83 (ref), u81 (ref)
    -- upvalues: hasUserSelectedTab (val), reportStabilizedTab (val), u84 (ref), u82 (ref), u77 (val), u79 (ref)
    if FFlagExpChatUseChannelTabsStore then
        local u4 = GetChannelTabsStore(false)
        local u8 = Signals.createEffect(function(a1)
            -- Line: 213
            -- upvalues: u4 (val), isStickyTabRestoreEnabled (upval), perUserAppStorage (upval), u78 (upval)
            -- upvalues: u83 (upval), u81 (upval), hasUserSelectedTab (upval), reportStabilizedTab (upval), u84 (upval)
            -- upvalues: u82 (upval)
            local u4_2 = u4.getSelectedTabName(a1)

            if u4_2 ~= nil then
                if isStickyTabRestoreEnabled() then
                    local GameId = game.GameId
                    perUserAppStorage.updateEntry(
                        "ExpChatStickyTab",
                        function(a1) -- Line: 80; upvalues: u4_2 (val), GameId (val); types: a1: table
                            if a1.tabName == u4_2 and a1.experienceId == GameId then
                                return nil
                            end

                            return {tabName = u4_2, experienceId = GameId}
                        end
                    )
                end

                local v1 = u78

                if u83 ~= nil then
                    if v1 == nil or u4_2 == nil then
                        return
                    end

                    local v2 = false

                    if u81 ~= nil then
                        v2 = true

                        if u81.status ~= "switched" then
                            v2 = u81.status == "already_on_tab"
                        end
                    end

                    if not v2 and hasUserSelectedTab(v1) then
                        reportStabilizedTab(u84)
                        return
                    end

                    u84 = u4_2

                    if u82 and u4_2 == u82 then
                        reportStabilizedTab(u4_2)
                    end
                end
            end
        end)

        u4.setOnChannelTabAdded(function(a1) -- Line: 221; upvalues: u77 (upval)
            u77:goToStickyTab(a1)
        end)

        function u79() -- Line: 224; upvalues: u8 (val), u4 (val)
            u8()
            u4.setOnChannelTabAdded(nil)
        end

        return
    end

    local u17 = a1.changed:connect(function(a1, a2)
        -- Line: 229
        -- upvalues: isStickyTabRestoreEnabled (upval), perUserAppStorage (upval), u78 (upval), u83 (upval), u81 (upval)
        -- upvalues: hasUserSelectedTab (upval), reportStabilizedTab (upval), u84 (upval), u82 (upval)
        local selectedTabName = a1.ChannelTabs.selectedTabName

        if selectedTabName ~= nil and selectedTabName ~= a2.ChannelTabs.selectedTabName then
            if isStickyTabRestoreEnabled() then
                local GameId = game.GameId
                perUserAppStorage.updateEntry(
                    "ExpChatStickyTab",
                    function(a1) -- Line: 80; upvalues: selectedTabName (val), GameId (val); types: a1: table
                        if a1.tabName == selectedTabName and a1.experienceId == GameId then
                            return nil
                        end

                        return {tabName = selectedTabName, experienceId = GameId}
                    end
                )
            end

            local v1 = u78

            if u83 ~= nil then
                if v1 == nil or selectedTabName == nil then
                    return
                end

                local v2 = false

                if u81 ~= nil then
                    v2 = true

                    if u81.status ~= "switched" then
                        v2 = u81.status == "already_on_tab"
                    end
                end

                if not v2 and hasUserSelectedTab(v1) then
                    reportStabilizedTab(u84)
                    return
                end

                u84 = selectedTabName

                if u82 and selectedTabName == u82 then
                    reportStabilizedTab(selectedTabName)
                end
            end
        end
    end)

    function u79() -- Line: 236; upvalues: u17 (val)
        u17:disconnect()
    end

    local selectedTabName = a1:getState().ChannelTabs.selectedTabName

    if selectedTabName ~= nil then
        if isStickyTabRestoreEnabled() then
            local GameId = game.GameId
            perUserAppStorage.updateEntry(
                "ExpChatStickyTab",
                function(a1) -- Line: 80; upvalues: selectedTabName (val), GameId (val); types: a1: table
                    if a1.tabName == selectedTabName and a1.experienceId == GameId then
                        return nil
                    end

                    return {tabName = selectedTabName, experienceId = GameId}
                end
            )
        end

        local v1 = u78

        if u83 ~= nil then
            if v1 == nil or selectedTabName == nil then
                return
            end

            local v2 = false

            if u81 ~= nil then
                v2 = true

                if u81.status ~= "switched" then
                    v2 = u81.status == "already_on_tab"
                end
            end

            if not v2 and hasUserSelectedTab(v1) then
                reportStabilizedTab(u84)
                return
            end

            u84 = selectedTabName

            if u82 and selectedTabName == u82 then
                reportStabilizedTab(selectedTabName)
            end
        end
    end
end

local function watchForDeveloperDefault()
    -- Line: 251
    -- upvalues: TextChatService (val), u81 (ref), u78 (ref), hasUserSelectedTab (val), handleStickyTabEvent (val)
    -- upvalues: u82 (ref), FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val), u83 (ref), u84 (ref)
    -- upvalues: reportStabilizedTab (val), u80 (ref)
    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

    if ChatInputBarConfiguration == nil then
        return
    end

    local function onTargetChanged()
        -- Line: 256
        -- upvalues: ChatInputBarConfiguration (val), u81 (upval), u78 (upval), hasUserSelectedTab (upval)
        -- upvalues: handleStickyTabEvent (upval), u82 (upval), FFlagExpChatUseChannelTabsStore (upval)
        -- upvalues: GetChannelTabsStore (upval), u83 (upval), u84 (upval), reportStabilizedTab (upval)
        local v1, v2
        local TargetTextChannel = ChatInputBarConfiguration.TargetTextChannel

        if u81 then
            v1 = false

            if u81 ~= nil then
                v1 = false

                if u81.status == "pending" then
                    v1 = true
                end
            end

            if v1
                and TargetTextChannel
                and TargetTextChannel.Name ~= "RBXGeneral"
                and TargetTextChannel.Name ~= u81.tabName then
                v1 = false

                if u78 ~= nil then
                    v1 = hasUserSelectedTab(u78)
                end

                v2 = if not v1 then "developer_default" else "other_tab_pinned"
                handleStickyTabEvent(u81.tabName, v2)
            end
        end

        if TargetTextChannel and TargetTextChannel.Name ~= "RBXGeneral" then
            v1 = false

            if u78 ~= nil then
                v1 = hasUserSelectedTab(u78)
            end

            if not v1 then
                u82 = TargetTextChannel.Name
                v2 = u78
                local selectedTabName = if not v2 then
                    nil
                else
                    if not FFlagExpChatUseChannelTabsStore then
                        v2:getState().ChannelTabs.selectedTabName
                    else
                        GetChannelTabsStore(false).getSelectedTabName(false)
                local v3 = u78

                if u83 ~= nil then
                    if v3 == nil or selectedTabName == nil then
                        return
                    end

                    u84 = selectedTabName

                    if u82 and selectedTabName == u82 then
                        reportStabilizedTab(selectedTabName)
                    end
                end
            end
        end
    end

    onTargetChanged()

    u80 = ChatInputBarConfiguration:GetPropertyChangedSignal("TargetTextChannel"):Connect(onTargetChanged)
end

function u77.start(a1, a2)
    -- Line: 291
    -- upvalues: u78 (ref), u85 (ref), u81 (ref), isStickyTabRestoreEnabled (val), readStickyTab (val)
    -- upvalues: StickyTabCounters (val), u83 (ref), u76 (val), FFlagExpChatUseChannelTabsStore (val)
    -- upvalues: GetChannelTabsStore (val), reportStabilizedTab (val), hasUserSelectedTab (val), u84 (ref), u82 (ref)
    -- upvalues: watchForDeveloperDefault (val), watchForTabChanges (val)
    a1:stop()

    u78 = a2
    u85 = os.clock()
    u81 = if not isStickyTabRestoreEnabled() then nil else readStickyTab()

    if isStickyTabRestoreEnabled() then
        local reportStarted = StickyTabCounters.reportStarted
        local tabName = if not u81 then nil else u81.tabName
        local v1 = false

        if u81 ~= nil then
            v1 = false

            if u81.status == "pending" then
                v1 = true
            end
        end

        reportStarted(tabName, v1)
    end

    u83 = task.delay(
        u76,
        function()
            -- Line: 302
            -- upvalues: a2 (val), FFlagExpChatUseChannelTabsStore (upval), GetChannelTabsStore (upval), u78 (upval)
            -- upvalues: u83 (upval), reportStabilizedTab (upval)
            local selectedTabName = if not FFlagExpChatUseChannelTabsStore then
                a2:getState().ChannelTabs.selectedTabName
            else
                GetChannelTabsStore(false).getSelectedTabName(false)
            local v1 = u78

            if u83 ~= nil then
                if v1 == nil then
                    return
                end

                reportStabilizedTab(selectedTabName)
            end
        end
    )
    local selectedTabName = if not FFlagExpChatUseChannelTabsStore then
        a2:getState().ChannelTabs.selectedTabName
    else
        GetChannelTabsStore(false).getSelectedTabName(false)
    local v2 = u78

    if u83 ~= nil and v2 ~= nil and selectedTabName ~= nil then
        if not hasUserSelectedTab(v2) then
            u84 = selectedTabName

            if u82 and selectedTabName == u82 then
                reportStabilizedTab(selectedTabName)
            end
        else
            reportStabilizedTab(selectedTabName)
        end
    end

    watchForDeveloperDefault()
    watchForTabChanges(a2)

    if u81 then
        local v3 = false

        if u81 ~= nil then
            v3 = false

            if u81.status == "pending" then
                v3 = true
            end
        end

        if v3 then
            a1:goToStickyTab(u81.tabName)
        end
    end
end

function u77.goToStickyTab(a1, a2)
    -- Line: 318
    -- upvalues: u78 (ref), u81 (ref), FFlagExpChatUseChannelTabsStore (val), GetChannelTabsStore (val), u85 (ref)
    -- upvalues: u76 (val), handleStickyTabEvent (val), hasUserSelectedTab (val)
    -- types: a1: table, a2: string
    local u2 = u78
    local v1 = false

    if u81 ~= nil then
        v1 = false

        if u81.status == "pending" then
            v1 = true

            if a2 ~= nil then
                v1 = u81.tabName == a2
            end
        end
    end

    if v1 and u2 ~= nil then
        local allChannelTabs = if not FFlagExpChatUseChannelTabsStore then
            u2:getState().ChannelTabs.allChannelTabs
        else
            GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs

        if allChannelTabs[a2] then
            local u38 = u76 < os.clock() - u85
            task.defer(function()
                -- Line: 330
                -- upvalues: u78 (upval), u2 (val), a2 (val), u81 (upval), FFlagExpChatUseChannelTabsStore (upval)
                -- upvalues: GetChannelTabsStore (upval), handleStickyTabEvent (upval), u38 (val)
                -- upvalues: hasUserSelectedTab (upval)
                if u78 == u2 then
                    local v1 = false

                    if u81 ~= nil then
                        v1 = false

                        if u81.status == "pending" then
                            v1 = true

                            if a2 ~= nil then
                                v1 = u81.tabName == a2
                            end
                        end
                    end

                    if v1 then
                        local allChannelTabs = if not FFlagExpChatUseChannelTabsStore then
                            u2:getState().ChannelTabs.allChannelTabs
                        else
                            GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs

                        if not allChannelTabs[a2] then
                            handleStickyTabEvent(a2, "tab_removed")
                            return
                        end

                        if u38 then
                            handleStickyTabEvent(a2, "too_late")
                            return
                        end

                        if not ((if not FFlagExpChatUseChannelTabsStore then
                                u2:getState().ChannelTabs.selectedTabName
                            else
                                GetChannelTabsStore(false).getSelectedTabName(false))
                                == a2)
                            and hasUserSelectedTab(u2) then
                            handleStickyTabEvent(a2, "other_tab_pinned")
                            return
                        end

                        handleStickyTabEvent(a2, if not v1 then "switched" else "already_on_tab")
                    end
                end
            end)
        end
    end
end

function u77.stop(a1)
    -- Line: 351
    -- upvalues: u81 (ref), u82 (ref), u84 (ref), u83 (ref), u78 (ref), u80 (ref), u79 (ref)
    u81 = nil
    u82 = nil
    u84 = nil

    if u83 then
        task.cancel(u83)

        u83 = nil
    end

    u78 = nil

    if u80 then
        u80:Disconnect()

        u80 = nil
    end

    local v1 = u79

    if v1 then
        u79 = nil
        v1()
    end
end

return u77