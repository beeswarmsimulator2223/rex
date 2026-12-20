-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.ChatWindowApp
-- Decompile time: 13.18 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local Roact = require(Parent.Roact)
local React = require(Parent.React)
local RoactRodux = require(Parent.RoactRodux)
local Cryo = require(Parent.Cryo)
local SignalsReact = require(Parent.SignalsReact)
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local memoize = require(ExpChat.memoize)
local Signals = require(Parent.Signals)
local createEffect = Signals.createEffect
local FFlagExpChatEnableV2ChatWindow = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local FFlagEnableVerifiedBadgeStore = require(Parent.SharedFlags).FFlagEnableVerifiedBadgeStore
local UI = script.Parent.UI
local ChatWindowMessageSource = require(UI.ChatWindow.ChatWindowMessageSource)
local FFlagExpChatUseChannelTabsStore = require(Parent.SharedFlags).FFlagExpChatUseChannelTabsStore
local GetChannelTabsStore = if not FFlagExpChatUseChannelTabsStore then
    nil
else
    require(ExpChat.Stores.GetChannelTabsStore)
local u76 = game:DefineFastFlag("ExpChatMoveMessagesStoreToInit", false)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatMessagesStoreUseProxy = require(ExpChat.Flags.FFlagExpChatMessagesStoreUseProxy)

local function readByMessageIdAsTable(a1, a2) -- Line: 33; upvalues: FFlagExpChatMessagesStoreUseProxy (val)
    local v1 = if not a2 then a1.getByMessageId(false) else a1.getByMessageId(a2)

    if not FFlagExpChatMessagesStoreUseProxy then
        return v1
    end

    local v2 = {}

    for i, j in v1 do
        v2[i] = j
    end

    return v2
end

local v1 = Roact.Component:extend("ChatWindowApp")
v1.defaultProps = {
    LayoutOrder = 1,
    messages = if not FFlagExpChatEnableV2ChatWindow then {} else nil,
    size = UDim2.fromScale(1, 1),
}
local u120 = if not GetFFlagTextChatEnableUniverseChatTabs() then
    memoize(function(a1, a2, a3) -- Line: 88; upvalues: List (val)
        if not a2 then
            return List.map(
                a1.windowMessagesInOrder,
                function(a1_2) -- Line: 90; upvalues: a1 (val)
                    return a1.byMessageId[a1_2]
                end
            )
        end

        if a3 then
            return List.map(
                a1.windowMessagesInOrderByTabId[a3.Name] or {},
                function(a1_2) -- Line: 97; upvalues: a1 (val)
                    return a1.byMessageId[a1_2]
                end
            )
        end

        return {}
    end)
else
    memoize(function(a1, a2, a3, a4) -- Line: 56; upvalues: List (val), FFlagExpChatGlobalTabDefault (val)
        if not a2 then
            return List.map(
                a1.windowMessagesInOrder,
                function(a1_2) -- Line: 58; upvalues: a1 (val)
                    return a1.byMessageId[a1_2]
                end
            )
        end

        local Name = a4

        if not FFlagExpChatGlobalTabDefault then
            if a3 and a1.windowMessagesInOrderByTabId[a3.Name] then
                Name = a3.Name
            end
        elseif a3 and a1.windowMessagesInOrderByTabId[a3.Name] and a4 ~= "RBXGlobal" then
            Name = a3.Name
        end

        if Name then
            return List.map(
                a1.windowMessagesInOrderByTabId[Name] or {},
                function(a1_2) -- Line: 79; upvalues: a1 (val)
                    return a1.byMessageId[a1_2]
                end
            )
        end

        return {}
    end)

if not FFlagExpChatEnableV2ChatWindow then
    function v1.init(a1) -- Line: 108; upvalues: GetMessagesStore (val), u76 (val), readByMessageIdAsTable (val)
        a1.MessagesStore = GetMessagesStore(false)
        a1.disposeEffects = {}

        if u76 and a1.MessagesStore then
            a1.state = {
                messagesState = {
                    byMessageId = readByMessageIdAsTable(a1.MessagesStore),
                    windowMessagesInOrder = a1.MessagesStore.getWindowMessagesInOrder(false),
                    windowMessagesInOrderByTabId = a1.MessagesStore.getWindowMessagesInOrderByTabId(false),
                },
            }
            return
        end

        a1.state = {}
    end

    function v1.didMount(a1) -- Line: 127; upvalues: u76 (val), readByMessageIdAsTable (val), createEffect (val)
        if a1.MessagesStore then
            if not u76 then
                local v1 = {
                    byMessageId = readByMessageIdAsTable(a1.MessagesStore),
                    windowMessagesInOrder = a1.MessagesStore.getWindowMessagesInOrder(false),
                    windowMessagesInOrderByTabId = a1.MessagesStore.getWindowMessagesInOrderByTabId(false),
                }

                if v1 then
                    a1:setState({messagesState = v1})
                end
            end

            table.insert(
                a1.disposeEffects,
                (createEffect(function(a1_2) -- Line: 148; upvalues: readByMessageIdAsTable (upval), a1 (val)
                    local v1 = readByMessageIdAsTable(a1.MessagesStore, a1_2)
                    local v2 = a1.MessagesStore.getWindowMessagesInOrder(a1_2)
                    local v3 = a1.MessagesStore.getWindowMessagesInOrderByTabId(a1_2)

                    if v1 or v2 or v3 then
                        a1:setState({
                            messagesState = {
                                byMessageId = v1,
                                windowMessagesInOrder = v2,
                                windowMessagesInOrderByTabId = v3,
                            },
                        })
                    end
                end))
            )
        end
    end

    function v1.willUnmount(a1) -- Line: 168
        if a1.disposeEffects then
            for i, v in ipairs(a1.disposeEffects) do
                v()
            end

            a1.disposeEffects = {}
        end
    end
end

function v1.render(a1)
    -- Line: 178
    -- upvalues: FFlagExpChatEnableV2ChatWindow (val), GetFFlagTextChatEnableUniverseChatTabs (val), u120 (ref)
    -- upvalues: Roact (val), ChatWindowMessageSource (val)
    local v1 = nil

    if not FFlagExpChatEnableV2ChatWindow then
        local messagesState = a1.state.messagesState
        v1 = if not messagesState then
            {}
        else
            if not GetFFlagTextChatEnableUniverseChatTabs() then
                u120(messagesState, a1.props.isChannelBarVisible, a1.props.targetTextChannel)
            else
                u120(messagesState, a1.props.isChannelBarVisible, a1.props.targetTextChannel, a1.props.selectedChannelName)
    end

    return Roact.createElement(
        ChatWindowMessageSource,
        {
            LayoutOrder = a1.props.LayoutOrder,
            messages = if not FFlagExpChatEnableV2ChatWindow then v1 else nil,
            size = a1.props.size,
            transparencyValue = a1.props.transparencyValue,
            textTransparency = a1.props.textTransparency,
            onHovered = a1.props.onHovered,
            onUnhovered = a1.props.onUnhovered,
            verifiedUserIds = a1.props.verifiedUserIds,
            activateWhisperMode = a1.props.activateWhisperMode,
            resetTargetChannel = a1.props.resetTargetChannel,
            visible = a1.props.visible,
            onAbsoluteSizeChanged = a1.props.onAbsoluteSizeChanged,
            onAbsolutePositionChanged = a1.props.onAbsolutePositionChanged,
            chatWindowSettings = a1.props.chatWindowSettings,
            showTranslationButton = a1.props.showTranslationButton,
            targetTextChannel = a1.props.targetTextChannel,
            selectedChannelName = a1.props.selectedChannelName,
            scrollResetKey = a1.props.selectedChannelName,
            isChannelBarVisible = a1.props.isChannelBarVisible,
            onFocus = a1.props.onFocus,
            onUnfocus = a1.props.onUnfocus,
        }
    )
end

local function haveSameTabNames(a1, a2) -- Line: 228
    if a1 == a2 then
        return true
    end

    for i in a1 do
        if a2[i] == nil then
            return false
        end
    end

    for j in a2 do
        if a1[j] == nil then
            return false
        end
    end

    return true
end

local u158 = React.memo(v1)

return (RoactRodux.connect(
    function(a1) -- Line: 277; upvalues: FFlagExpChatUseChannelTabsStore (val), FFlagEnableVerifiedBadgeStore (val)
        local v1 = nil

        if not FFlagExpChatUseChannelTabsStore then
            local ChannelTabs = a1.ChannelTabs
            local selectedChannelName = a1.TextChannels.selectedChannelName
            v1 = if not selectedChannelName then
                ChannelTabs and ChannelTabs.selectedTabName or "RBXGeneral"
            else
                if not ChannelTabs then
                    ChannelTabs and ChannelTabs.selectedTabName or "RBXGeneral"
                else
                    if not ChannelTabs.allChannelTabs[selectedChannelName] then
                        ChannelTabs and ChannelTabs.selectedTabName or "RBXGeneral"
                    else
                        selectedChannelName
        end

        return {
            chatIntervention = a1.ChatIntervention,
            verifiedUserIds = if not FFlagEnableVerifiedBadgeStore then a1.VerifiedUsers else nil,
            targetTextChannel = a1.TextChannels.targetTextChannel,
            selectedChannelName = v1,
            roduxSelectedChannelName = if not FFlagExpChatUseChannelTabsStore then nil else a1.TextChannels.selectedChannelName,
        }
    end,
    function(a1) -- Line: 301; upvalues: GetTransparencyStore (val)
        return {
            onFocus = function() -- Line: 303; upvalues: GetTransparencyStore (upval)
                return GetTransparencyStore(false).setContextMenuOpen()
            end,
            onUnfocus = function() -- Line: 307; upvalues: GetTransparencyStore (upval)
                return GetTransparencyStore(false).clearContextMenuOpen()
            end,
        }
    end
)(
    if not FFlagExpChatUseChannelTabsStore then
        v1
    else
        function(a1)
            -- Line: 247
            -- upvalues: React (val), Signals (val), GetChannelTabsStore (val), SignalsReact (val), u158 (val)
            -- upvalues: Cryo (val)
            local v1 = SignalsReact.useSignalState(
                (React.useMemo(
                    function() -- Line: 248; upvalues: Signals (upval), GetChannelTabsStore (upval)
                        return Signals.createComputed(
                            function(a1) -- Line: 249; upvalues: GetChannelTabsStore (upval)
                                local v1 = GetChannelTabsStore(false).getChannelTabsState(a1)
                                return {
                                    allChannelTabs = v1.allChannelTabs,
                                    selectedTabName = v1.selectedTabName,
                                }
                            end,
                            function(a1, a2) -- Line: 255
                                local v1 = false

                                if a1.selectedTabName == a2.selectedTabName then
                                    local allChannelTabs = a1.allChannelTabs
                                    local allChannelTabs_2 = a2.allChannelTabs

                                    if allChannelTabs == allChannelTabs_2 then
                                        return true
                                    end

                                    for i in allChannelTabs do
                                        if allChannelTabs_2[i] == nil then
                                            return false
                                        end
                                    end

                                    for j in allChannelTabs_2 do
                                        if allChannelTabs[j] == nil then
                                            return false
                                        end
                                    end

                                    v1 = true
                                end

                                return v1
                            end
                        )
                    end,
                    {}
                ))
            )
            local roduxSelectedChannelName = a1.roduxSelectedChannelName

            return React.createElement(
                u158,
                Cryo.Dictionary.union(
                    a1,
                    {
                        selectedChannelName = if not roduxSelectedChannelName then
                            v1.selectedTabName or "RBXGeneral"
                        else
                            if not v1.allChannelTabs[roduxSelectedChannelName] then
                                v1.selectedTabName or "RBXGeneral"
                            else
                                roduxSelectedChannelName,
                    }
                )
            )
        end
))