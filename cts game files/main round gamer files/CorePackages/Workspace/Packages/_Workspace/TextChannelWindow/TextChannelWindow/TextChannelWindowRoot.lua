-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowRoot
-- Decompile time: 34.98 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local TextChannelWindowAnalytics = require(script.Parent.TextChannelWindowAnalytics)
local TextChannelWindowPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.TextChannelWindowPerfTracker
local FFlagExpChatMessageListInlineMetrics = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatMessageListInlineMetrics
local ChatApp = require(script.Parent.ChatApp)

require(script.Parent.Message)

local mountToTargetInstance = require(script.Parent.mountToTargetInstance)
local useTextChannelWindowProps = require(script.Parent.useTextChannelWindowProps)
local useLocalUserInTextChannel = require(script.Parent.useLocalUserInTextChannel)
local useAvailabilitySystemMessage = require(script.Parent.useAvailabilitySystemMessage)
local ChatAvailabilityContext = require(script.Parent.ChatAvailabilityContext)
local MessageWriterContext = require(script.Parent.MessageWriterContext)
local createChannelMessagesStore = require(script.Parent.createChannelMessagesStore)
local TextChatServiceBridge = require(script.Parent.TextChatServiceBridge)
local useWelcomeSystemMessage = require(script.Parent.useWelcomeSystemMessage)
local useSummarySystemMessage = require(script.Parent.useSummarySystemMessage)
local thirdPartySummaryEligibility = require(script.Parent.thirdPartySummaryEligibility)
local ExpChatMessageHistoryExperimentation = require(Parent.SocialExperiments).ExpChatMessageHistoryExperimentation
local FFlagExpChatTextChannelWindowHistoryReplay = require(script.Parent.Flags.FFlagExpChatTextChannelWindowHistoryReplay)
local TextChatService = game:GetService("TextChatService")
local useLocalUserChatAvailability = ChatAvailabilityContext.useLocalUserChatAvailability
local u107 = Signals.createSignal({})

local function getWindowName(a1) -- Line: 32; types: a1: userdata
    return a1.Name
end

local function getTargetName(a1) -- Line: 36; types: a1: userdata
    local Target = a1.Target

    if Target and Target:IsA("TextChannel") then
        return Target.Name
    end

    return nil
end

local function TextChannelWindowRoot(a1)
    -- Line: 52
    -- upvalues: useTextChannelWindowProps (val), useLocalUserInTextChannel (val), useLocalUserChatAvailability (val)
    -- upvalues: React (val), u107 (val), useAvailabilitySystemMessage (val), useWelcomeSystemMessage (val)
    -- upvalues: useSummarySystemMessage (val), TextChannelWindowPerfTracker (val), TextChannelWindowAnalytics (val)
    -- upvalues: TextChatService (val), Signals (val), ChatApp (val), FFlagExpChatMessageListInlineMetrics (val)
    -- types: a1: table
    local v1
    local v2 = useTextChannelWindowProps(a1.textChannelWindow)
    local target = v2.target
    local v3 = useLocalUserInTextChannel(target, a1.localUserId)
    local u16 = if (if target ~= nil then if v3 then "member" else "not-member" else "no-channel")
        ~= "member" then
        nil
    else
        target
    local v4 = useLocalUserChatAvailability()
    local useMemo = React.useMemo
    local v5 = {u16, a1.getChannelMessages, u107}
    local u29 = useMemo(
        function() -- Line: 71; upvalues: u16 (val), a1 (val), u107 (upval)
            if u16 then
                return a1.getChannelMessages(u16)
            end

            return u107
        end,
        v5
    )

    useAvailabilitySystemMessage(v4, target)
    useWelcomeSystemMessage(u16, a1.localUserId)
    useSummarySystemMessage(u16, a1.getIsEligibleForSummary)

    local Name = a1.textChannelWindow.Name
    local u48 = React.useRef(false)
    local loadStartTime = a1.loadStartTime
    local v6 = {Name, loadStartTime}

    React.useEffect(
        function()
            -- Line: 87
            -- upvalues: u48 (val), TextChannelWindowPerfTracker (upval), Name (val), TextChannelWindowAnalytics (upval)
            -- upvalues: loadStartTime (val), TextChatService (upval)
            if not u48.current then
                u48.current = true
                TextChannelWindowPerfTracker.finishMountTTI(Name)

                if TextChannelWindowAnalytics.getFFlagExpChatTelemetryEnabled() and loadStartTime then
                    local v1 = os.clock() - loadStartTime
                    TextChatService:SendExpChatLoadSuccess(v1, nil, "text_channel_window", Name)
                end
            end
        end,
        v6
    )

    local u60 = React.useRef({})
    local v7 = {u29, Name}

    React.useEffect(
        function()
            -- Line: 101
            -- upvalues: TextChannelWindowAnalytics (upval), Signals (upval), u29 (val), u60 (val)
            -- upvalues: TextChatService (upval), Name (val)
            if TextChannelWindowAnalytics.getFFlagExpChatTelemetryEnabled()
                and TextChannelWindowAnalytics.getFFlagExpChatUseUpdatedMessageRendered() then
                return (Signals.createEffect(function(a1)
                    -- Line: 108
                    -- upvalues: u29 (upval), u60 (upval), TextChannelWindowAnalytics (upval), TextChatService (upval)
                    -- upvalues: Name (upval)
                    local messageId, textChatMessageInstance

                    for i, j in (u29(a1)) do
                        messageId = j.messageId

                        if messageId and not u60.current[messageId] then
                            u60.current[messageId] = true

                            if TextChannelWindowAnalytics.shouldSendMessageRenderedTelemetry() then
                                textChatMessageInstance = j.textChatMessageInstance

                                if textChatMessageInstance then
                                    if not game:GetEngineFeature("ExpChatGlobalChatEngineTelemetryEnabled") then
                                        TextChatService:SendExpChatMessageClientRendered(textChatMessageInstance, "text_channel_window")
                                    else
                                        TextChatService:SendExpChatMessageClientRendered(textChatMessageInstance, "text_channel_window", -1, Name)
                                    end
                                end
                            end
                        end
                    end
                end))
            end
        end,
        v7
    )

    return React.createElement(
        ChatApp,
        {
            messagesSignal = u29,
            localUserId = a1.localUserId,
            targetChannel = u16,
            channelState = v1,
            canLocalUserChat = v4.canChat,
            backgroundColor = v2.backgroundColor,
            fontFace = v2.fontOverride,
            windowName = Name,
            windowInstance = a1.textChannelWindow,
            showAvatars = if not FFlagExpChatMessageListInlineMetrics then nil else v2.showAvatars,
        }
    )
end

local u115 = React.Component:extend("TextChannelWindowErrorBoundary")

function u115.init(a1) -- Line: 154
    a1.state = {hasError = false}
end

function u115.getDerivedStateFromError(a1) -- Line: 158
    return {hasError = true}
end

function u115.componentDidCatch(a1, a2, a3) -- Line: 162
end

function u115.render(a1) -- Line: 164
    if a1.state.hasError then
        return nil
    end

    return a1.props.children
end

local function onScriptError(a1, a2, a3) -- Line: 172; types: a1: string, a2: string?, a3: userdata?
end

local u121 = {}
local u122 = {}
local u123 = false

return {
    start = function()
        -- Line: 181
        -- upvalues: ChatAvailabilityContext (val), FFlagExpChatTextChannelWindowHistoryReplay (val)
        -- upvalues: createChannelMessagesStore (val), ExpChatMessageHistoryExperimentation (val)
        -- upvalues: thirdPartySummaryEligibility (val), TextChannelWindowAnalytics (val), u122 (val)
        -- upvalues: TextChatService (val), u121 (val), TextChannelWindowPerfTracker (val), React (val), u115 (val)
        -- upvalues: MessageWriterContext (val), TextChannelWindowRoot (val), mountToTargetInstance (val), u123 (ref)
        -- upvalues: onScriptError (val), TextChatServiceBridge (val)
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            return
        end

        local u8 = tostring(LocalPlayer.UserId)

        local function canLocalUserChat() -- Line: 189; upvalues: ChatAvailabilityContext (upval), LocalPlayer (val)
            return ChatAvailabilityContext.resolve(LocalPlayer.ChatAvailabilityStatus).canChat
        end

        local u20 = if not FFlagExpChatTextChannelWindowHistoryReplay then
            createChannelMessagesStore()
        else
            createChannelMessagesStore({
                getHistoryArm = function()
                    -- Line: 196
                    -- upvalues: ExpChatMessageHistoryExperimentation (upval), ChatAvailabilityContext (upval)
                    -- upvalues: LocalPlayer (val)
                    return ExpChatMessageHistoryExperimentation.getHistoryArm(ChatAvailabilityContext.resolve(LocalPlayer.ChatAvailabilityStatus).canChat)
                end,
                logHistoryExposure = function()
                    -- Line: 199
                    -- upvalues: ExpChatMessageHistoryExperimentation (upval), ChatAvailabilityContext (upval)
                    -- upvalues: LocalPlayer (val)
                    ExpChatMessageHistoryExperimentation.logExposure(ChatAvailabilityContext.resolve(LocalPlayer.ChatAvailabilityStatus).canChat)
                end,
            })
        local u25 = thirdPartySummaryEligibility.create(u8)

        local function flushWindowStatus(a1)
            -- Line: 208
            -- upvalues: TextChannelWindowAnalytics (upval), u122 (upval), TextChatService (upval)
            -- types: a1: userdata
            if not TextChannelWindowAnalytics.getFFlagExpChatTelemetryEnabled() then
                return
            end

            local v1 = u122[a1]

            if v1 then
                local v2 = os.clock() - v1.lastChangeTime
                local openDuration = v1.openDuration
                local v3 = openDuration + (if not v1.isOpen then 0 else v2)
                local closedDuration = v1.closedDuration
                local v4 = closedDuration + (if v1.isOpen then 0 else v2)

                TextChatService:SendExpChatWindowStatusChange(v4, v3, 0, 0, "text_channel_window", a1.Name)

                u122[a1] = nil
            end
        end

        local function onAdded(a1)
            -- Line: 243
            -- upvalues: u20 (ref), TextChannelWindowAnalytics (upval), React (upval), u115 (upval)
            -- upvalues: MessageWriterContext (upval), ChatAvailabilityContext (upval), LocalPlayer (val)
            -- upvalues: TextChannelWindowRoot (upval), u8 (val), u25 (val), TextChannelWindowPerfTracker (upval)
            -- upvalues: mountToTargetInstance (upval), u121 (upval), u122 (upval), flushWindowStatus (val)
            -- types: a1: userdata
            local v1 = if not TextChannelWindowAnalytics.getFFlagExpChatTelemetryEnabled() then
                nil
            else
                os.clock()
            local v2 = React.createElement(
                u115,
                nil,
                {
                    inner = React.createElement(
                        MessageWriterContext.Provider,
                        {
                            upsertMessage = function(a1_2) -- Line: 244; upvalues: a1 (val), u20 (upval)
                                local Target = a1.Target

                                if Target and Target:IsA("TextChannel") then
                                    u20.upsertMessage(Target, a1_2)
                                end
                            end,
                            removeMessage = function(a1_2) -- Line: 251; upvalues: a1 (val), u20 (upval); types: a1_2: string
                                local Target = a1.Target

                                if Target and Target:IsA("TextChannel") then
                                    u20.removeMessage(Target, a1_2)
                                end
                            end,
                        },
                        {
                            availability = React.createElement(
                                ChatAvailabilityContext.Provider,
                                {subjectPlayer = LocalPlayer},
                                {
                                    root = React.createElement(
                                        TextChannelWindowRoot,
                                        {
                                            localUserId = u8,
                                            textChannelWindow = a1,
                                            getChannelMessages = u20.getMessagesForChannel,
                                            getIsEligibleForSummary = u25.getIsEligible,
                                            loadStartTime = v1,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            )

            TextChannelWindowPerfTracker.startMountTTI(a1.Name)

            local v3 = mountToTargetInstance(a1, v2)

            if not v3 then
                local Target_2 = a1.Target
                local Name_2 = if not Target_2 then
                    nil
                else
                    if not Target_2:IsA("TextChannel") then nil else Target_2.Name

                TextChannelWindowAnalytics.emit(
                    TextChannelWindowAnalytics.Counters.Mount,
                    {
                        result = "failed",
                        has_target = Name_2 ~= nil,
                        target_text_channel_category = TextChannelWindowAnalytics.getChannelCategory(Name_2),
                    }
                )
            else
                u121[a1] = v3
                local Target = a1.Target
                local Name = if not Target then
                    nil
                else
                    if not Target:IsA("TextChannel") then nil else Target.Name

                TextChannelWindowAnalytics.emit(
                    TextChannelWindowAnalytics.Counters.Mount,
                    {
                        result = "success",
                        has_target = Name ~= nil,
                        target_text_channel_category = TextChannelWindowAnalytics.getChannelCategory(Name),
                    }
                )
            end

            if TextChannelWindowAnalytics.getFFlagExpChatTelemetryEnabled() then
                local v4 = a1.IsRendering == true
                u122[a1] = {
                    openDuration = 0,
                    closedDuration = 0,
                    isOpen = v4,
                    lastChangeTime = os.clock(),
                }

                ;(a1:GetPropertyChangedSignal("IsRendering")):Connect(function()
                    -- Line: 311
                    -- upvalues: u122 (upval), a1 (val)
                    local v1 = u122[a1]

                    if v1 then
                        local v2 = os.clock()
                        local v3 = v2 - v1.lastChangeTime
                        local v4 = a1.IsRendering == true
                        local v5 = u122
                        local v6 = {isOpen = v4, lastChangeTime = v2}
                        local openDuration = v1.openDuration
                        v6.openDuration = openDuration + (if not v1.isOpen then 0 else v3)
                        local closedDuration = v1.closedDuration
                        v6.closedDuration = closedDuration + (if v1.isOpen then 0 else v3)
                        v5[a1] = v6
                    end
                end)
            end

            a1.AncestryChanged:Connect(function()
                -- Line: 327
                -- upvalues: a1 (val), u121 (upval), TextChannelWindowPerfTracker (upval), flushWindowStatus (upval)
                if not a1:IsDescendantOf(game) then
                    local v1 = a1
                    local v2 = u121[v1]

                    if v2 then
                        local Target = v1.Target
                        local Name = if not Target then
                            nil
                        else
                            if not Target:IsA("TextChannel") then nil else Target.Name

                        if Name then
                            TextChannelWindowPerfTracker.cancelForChannel(Name)
                        end

                        flushWindowStatus(v1)
                        v2()

                        u121[v1] = nil
                    end
                end
            end)
        end

        if not u123 then
            u123 = true
            game:GetService("ScriptContext").Error:Connect(onScriptError)
        end

        local TextChatService_2 = game:GetService("TextChatService")

        if not FFlagExpChatTextChannelWindowHistoryReplay then
            TextChatServiceBridge(TextChatService_2, u8, u20)
        else
            local v1 = {
                whenCanChat = function(a1)
                    -- Line: 341
                    -- upvalues: ChatAvailabilityContext (upval), LocalPlayer (val)
                    -- types: a1: function
                    if ChatAvailabilityContext.resolve(LocalPlayer.ChatAvailabilityStatus).canChat then
                        a1()
                        return
                    end

                    local u9 = nil
                    u9 = ((LocalPlayer:GetPropertyChangedSignal("ChatAvailabilityStatus")):Connect(function()
                        -- Line: 347
                        -- upvalues: ChatAvailabilityContext (upval), LocalPlayer (upval), u9 (ref), a1 (val)
                        if ChatAvailabilityContext.resolve(LocalPlayer.ChatAvailabilityStatus).canChat then
                            u9:Disconnect()
                            a1()
                        end
                    end))
                end,
            }
            TextChatServiceBridge(TextChatService_2, u8, u20, v1)
        end

        for i, j in TextChatService_2:GetTextChannelWindows() do
            onAdded(j)
        end

        TextChatService_2.TextChannelWindowAdded:Connect(onAdded)

        TextChatService_2.TextChannelWindowRemoved:Connect(function(a1)
            -- Line: 229
            -- upvalues: u121 (upval), TextChannelWindowPerfTracker (upval), flushWindowStatus (val)
            -- types: a1: userdata
            local v1 = u121[a1]

            if v1 then
                local Target = a1.Target
                local Name = if not Target then
                    nil
                else
                    if not Target:IsA("TextChannel") then nil else Target.Name

                if Name then
                    TextChannelWindowPerfTracker.cancelForChannel(Name)
                end

                flushWindowStatus(a1)
                v1()

                u121[a1] = nil
            end
        end)

        if TextChannelWindowAnalytics.getFFlagExpChatTelemetryEnabled() then
            Players.PlayerRemoving:Connect(function(a1)
                -- Line: 369
                -- upvalues: LocalPlayer (val), u122 (upval), flushWindowStatus (val)
                if a1 == LocalPlayer then
                    for i in u122 do
                        flushWindowStatus(i)
                    end
                end
            end)
        end
    end,
    _onScriptError = onScriptError,
    _TextChannelWindowErrorBoundary = u115,
}