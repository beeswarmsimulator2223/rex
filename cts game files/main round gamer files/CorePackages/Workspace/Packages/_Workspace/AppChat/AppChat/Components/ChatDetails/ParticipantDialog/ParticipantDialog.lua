-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.ParticipantDialog.ParticipantDialog
-- Decompile time: 13.36 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Foundation = require(Parent.Foundation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local InputHandlers = require(Parent.InputHandlers)
local Logger = require(script.Parent.Logger)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useLayerCollector = require(Parent.UIBlox).Core.Layout.LayerCollector.useLayerCollector
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatDetailsTelemetryEvents = require(AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents)
local ChatDialogTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDialogTelemetryLayer)
local Menu = Foundation.Menu
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local InputSize = Foundation.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local u64 = UDim.new(0, 400)
local u65 = {
    showRemoveUserButton = false,
    showViewProfileButton = true,
    showChatButton = false,
    showTrustedFriendButton = false,
    isWideMode = false,
    viewProfileText = "localizedText.ViewProfile",
    chatText = "localizedText.Chat",
    reportUserText = "localizedText.ReportUser",
    removeFromGroupText = "localizedText.RemoveFromGroup",
    trustedFriendText = "localizedText.AddTrustedFriend",
    isTrustedFriendButtonDisabled = false,
}

function u65.openViewProfile(a1) -- Line: 79; upvalues: Logger (val)
    Logger:warning("openViewProfile was not passed to ParticipantDialog")
end

function u65.openChat(...) -- Line: 82; upvalues: Logger (val)
    Logger:warning("openChat was not passed to ParticipantDialog")
end

function u65.openReportUser(...) -- Line: 85; upvalues: Logger (val)
    Logger:warning("openReportUser was not passed to ParticipantDialog")
end

function u65.openRemoveUserDialog(...) -- Line: 88; upvalues: Logger (val)
    Logger:warning("openRemoveUserDialog was not passed to ParticipantDialog")
end

function u65.openTrustedFriend(...) -- Line: 91; upvalues: Logger (val)
    Logger:warning("openTrustedFriend was not passed to ParticipantDialog")
end

function u65.onDismiss(a1) -- Line: 94; upvalues: Logger (val)
    Logger:warning("onDismiss was not passed to ParticipantDialog")
end

function ParticipantDialog(a1)
    -- Line: 101
    -- upvalues: Cryo (val), u65 (val), useTelemetry (val), ChatDialogTelemetryLayer (val), React (val)
    -- upvalues: useLayerCollector (val), FocusNavigationEventNameEnum (val), InputHandlers (val), useAppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Logger (val), ChatDetailsTelemetryEvents (val)
    -- upvalues: PopoverSide (val), Menu (val), PopoverAlign (val), InputSize (val), u64 (val), Foundation (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u65, a1)
    local u10 = useTelemetry(ChatDialogTelemetryLayer.Context)
    local v1 = React.useRef(nil)
    local v2 = useLayerCollector()
    local v3, u21 = React.useState(true)
    local conversationId = u6.conversationId
    local participantId = u6.participantId
    local showRemoveUserButton = u6.showRemoveUserButton
    local unitTestScreenSize = u6.unitTestScreenSize or v2.absoluteSize
    local anchorRef = if not u6.anchorRef then
        nil
    else
        if not u6.anchorRef.current then nil else u6.anchorRef
    local onDismiss = u6.onDismiss

    if not onDismiss then
        function onDismiss() -- Line: 112
        end
    end

    local function v4() -- Line: 114; upvalues: u21 (val), onDismiss (val)
        u21(false)
        onDismiss()
    end

    local v5 = {}
    v5[FocusNavigationEventNameEnum.NavigateBack] = {
        handler = InputHandlers.onRelease(function(a1) -- Line: 121; upvalues: u21 (val), onDismiss (val)
            a1.cancelled = true
            u21(false)
            onDismiss()
        end),
    }
    local v6 = useAppFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isFocusable = v3,
        customEventHandlers = v5,
    })
    local u63 = React.useRef(false)
    local u64_2 = {}

    local function onDisabledActivated() -- Line: 140
    end

    local function insertAction(a1, a2, a3)
        -- Line: 142
        -- upvalues: u64_2 (val), onDisabledActivated (val), u63 (val), u21 (val)
        -- types: a1: string?, a2: function?, a3: boolean?
        table.insert(
            u64_2,
            {
                text = a1,
                isDisabled = a3,
                onActivated = if not a3 then
                    function() -- Line: 150; upvalues: u63 (upval), u21 (upval), a2 (val)
                        if u63.current then
                            return
                        end

                        u63.current = true
                        u21(false)

                        if a2 then
                            a2()
                        end
                    end
                else
                    onDisabledActivated,
            }
        )
    end

    if u6.showViewProfileButton then
        local viewProfileText = u6.viewProfileText

        local function u70() -- Line: 165; upvalues: Logger (upval), participantId (val), u6 (val)
            Logger:info("User activated viewProfile | userId: {}", participantId)
            u6.openViewProfile(participantId)
        end

        table.insert(
            u64_2,
            {
                text = viewProfileText,
                onActivated = function() -- Line: 150; upvalues: u63 (val), u21 (val), u70 (val)
                    if u63.current then
                        return
                    end

                    u63.current = true
                    u21(false)

                    if u70 then
                        u70()
                    end
                end,
            }
        )
    end

    if u6.showTrustedFriendButton then
        local trustedFriendText = u6.trustedFriendText

        local function u83() -- Line: 172; upvalues: Logger (upval), participantId (val), u6 (val)
            Logger:info("User activated openTrustedFriend | userId: {}", participantId)
            u6.openTrustedFriend(participantId)
        end

        local isTrustedFriendButtonDisabled = u6.isTrustedFriendButtonDisabled

        table.insert(
            u64_2,
            {
                text = trustedFriendText,
                isDisabled = isTrustedFriendButtonDisabled,
                onActivated = if not isTrustedFriendButtonDisabled then
                    function() -- Line: 150; upvalues: u63 (val), u21 (val), u83 (val)
                        if u63.current then
                            return
                        end

                        u63.current = true
                        u21(false)

                        if u83 then
                            u83()
                        end
                    end
                else
                    onDisabledActivated,
            }
        )
    end

    if u6.showChatButton then
        local chatText = u6.chatText

        local function u103()
            -- Line: 179
            -- upvalues: Logger (upval), participantId (val), u10 (val), ChatDetailsTelemetryEvents (upval), u6 (val)
            Logger:info("User activated openChat | userId: {}", participantId)

            u10.emit(
                ChatDetailsTelemetryEvents.ParticipantDialogChatClicked,
                {}
            )

            u6.openChat(participantId)
        end

        table.insert(
            u64_2,
            {
                text = chatText,
                onActivated = function() -- Line: 150; upvalues: u63 (val), u21 (val), u103 (val)
                    if u63.current then
                        return
                    end

                    u63.current = true
                    u21(false)

                    if u103 then
                        u103()
                    end
                end,
            }
        )
    end

    local reportUserText = u6.reportUserText

    local function u125()
        -- Line: 186
        -- upvalues: Logger (upval), participantId (val), conversationId (val), u10 (val)
        -- upvalues: ChatDetailsTelemetryEvents (upval), u6 (val)
        Logger:info("User activated reportUser | userId: {}, conversationId: {}", participantId, conversationId)

        u10.emit(
            ChatDetailsTelemetryEvents.ParticipantDialogReportUserClicked,
            {}
        )

        u6.openReportUser(participantId, conversationId)
    end

    table.insert(
        u64_2,
        {
            text = reportUserText,
            onActivated = function() -- Line: 150; upvalues: u63 (val), u21 (val), u125 (val)
                if u63.current then
                    return
                end

                u63.current = true
                u21(false)

                if u125 then
                    u125()
                end
            end,
        }
    )

    if showRemoveUserButton then
        local removeFromGroupText = u6.removeFromGroupText

        local function u153() -- Line: 193; upvalues: u6 (val), participantId (val), conversationId (val)
            u6.openRemoveUserDialog(participantId, conversationId)
        end

        table.insert(
            u64_2,
            {
                text = removeFromGroupText,
                onActivated = function() -- Line: 150; upvalues: u63 (val), u21 (val), u153 (val)
                    if u63.current then
                        return
                    end

                    u63.current = true
                    u21(false)

                    if u153 then
                        u153()
                    end
                end,
            }
        )
    end

    if anchorRef then
        return (React.createElement(
            Menu,
            {
                align = PopoverAlign.End,
                anchorRef = anchorRef,
                isOpen = v3,
                items = u64_2,
                onPressedOutside = v4,
                ref = v6,
                side = if not (unitTestScreenSize.Y / 2
                    < anchorRef.current.AbsolutePosition.Y
                        + anchorRef.current.AbsoluteSize.Y / 2) then
                    PopoverSide.Bottom
                else
                    PopoverSide.Top,
                size = InputSize.Medium,
                width = if not u6.isWideMode then nil else u64,
            }
        ))
    end

    return React.createElement(
        Foundation.View,
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
        {
            MenuAnchor = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -10),
                    Size = UDim2.fromOffset(400, 1),
                    ref = v1,
                }
            ),
            Menu = React.createElement(
                Menu,
                {
                    align = PopoverAlign.Center,
                    anchorRef = v1,
                    isOpen = v3,
                    items = u64_2,
                    onPressedOutside = v4,
                    ref = v6,
                    side = PopoverSide.Top,
                    size = InputSize.Medium,
                    width = if not u6.isWideMode then nil else u64,
                }
            ),
        }
    )
end

return memo(ParticipantDialog)