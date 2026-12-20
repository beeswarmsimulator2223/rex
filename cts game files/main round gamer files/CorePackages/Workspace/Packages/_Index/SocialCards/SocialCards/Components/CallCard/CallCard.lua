-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.CallCard.CallCard
-- Decompile time: 11.84 ms

local SocialCards = script:FindFirstAncestor("SocialCards")
local Parent = SocialCards.Parent
local Foundation = require(Parent.Foundation)
local FFlagFriendsCallingDebugTraceLua = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local GetFriendsCallingStore = require(Parent.FriendsCalling.GetFriendsCallingStore)
local logFriendsCallingTelemetry = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local startCall = require(Parent.FriendsCalling.startCall)
local FriendsCallingTelemetryEvent = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local React = require(Parent.React)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local CallCardStatus = require(SocialCards.Components.CallCard.CallCardStatus)
local CallDetailsDialog = require(SocialCards.Components.CallCard.CallDetailsDialog)
local mapCallCard = require(SocialCards.Components.CallCard.mapCallCard)
local parseCallCard = require(SocialCards.Components.CallCard.parseCallCard)
local RingingIndicator = require(SocialCards.Components.CallCard.RingingIndicator)
local useCallCard = require(SocialCards.Components.CallCard.useCallCard)
local FriendsCallingService = game:GetService("FriendsCallingService")
local u85 = UDim.new(0, 20)

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), React (val), parseCallCard (val), useCallCard (val)
    -- upvalues: FFlagFriendsCallingDebugTraceLua (val), logFriendsCallingTelemetry (val)
    -- upvalues: FriendsCallingTelemetrySurface (val), FriendsCallingTelemetryEvent (val)
    -- upvalues: FriendsCallingTelemetryEventType (val), GetFriendsCallingStore (val), FriendsCallingService (val)
    -- upvalues: startCall (val), mapCallCard (val), CallCardStatus (val), View (val), u85 (val), Icon (val)
    -- upvalues: IconSize (val), Text (val), RingingIndicator (val), CallDetailsDialog (val)
    local v1
    local v2 = useTokens()
    local useMemo = React.useMemo
    local v3 = {
        a1.call_id,
        a1.duration_seconds,
        a1.enable_join,
        a1.is_initiator,
        a1.status,
    }
    local u15, u16, u17, u18, u19 = useCallCard(
        (useMemo(
            function() -- Line: 43; upvalues: parseCallCard (upval), a1 (val)
                return parseCallCard.parseMessageCard({
                    call_id = a1.call_id,
                    duration_seconds = a1.duration_seconds,
                    enable_join = a1.enable_join,
                    is_initiator = a1.is_initiator,
                    status = a1.status,
                })
            end,
            v3
        ))
    )
    local callId = u15.callId
    local conversationId = a1.conversationId
    local v4, u26 = React.useState(false)
    local v5 = if not FFlagFriendsCallingDebugTraceLua then {} else {callId}
    local u37 = React.useCallback(
        function()
            -- Line: 56
            -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val), GetFriendsCallingStore (upval)
            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserExpandPip, FriendsCallingTelemetryEventType.UserAction, callId)
            end

            GetFriendsCallingStore(false).expand()
        end,
        v5
    )
    local v6 = {callId}
    local u45 = React.useCallback(
        function()
            -- Line: 67
            -- upvalues: u26 (val), FFlagFriendsCallingDebugTraceLua (upval), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val), FriendsCallingService (upval)
            u26(false)

            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.UserAnswerCall, FriendsCallingTelemetryEventType.UserAction, callId)
            end

            local success, err = pcall(function() -- Line: 77; upvalues: FriendsCallingService (upval), callId (upval)
                FriendsCallingService:AnswerCall(callId)
            end)

            if not success and FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallCard,
                    FriendsCallingTelemetryEvent.UserAnswerCallFailed,
                    FriendsCallingTelemetryEventType.Error,
                    callId,
                    {error = tostring(err)}
                )
            end
        end,
        v6
    )
    local v7 = {callId}
    v5 = React.useCallback(
        function() -- Line: 92; upvalues: u26 (val), FriendsCallingService (upval), callId (val)
            u26(false)

            pcall(function() -- Line: 94; upvalues: FriendsCallingService (upval), callId (upval)
                FriendsCallingService:EndCall(callId, "LuaEndAction")
            end)
        end,
        v7
    )
    local v8 = {conversationId}
    v6 = React.useCallback(
        function()
            -- Line: 98
            -- upvalues: u26 (val), conversationId (val), startCall (upval), FriendsCallingTelemetrySurface (upval)
            u26(false)

            local v1 = {conversationId = conversationId}
            startCall(
                {conversationId = conversationId},
                FriendsCallingTelemetrySurface.CallCard,
                v1
            )
        end,
        v8
    )
    local u63 = React.useCallback(
        function() -- Line: 104; upvalues: u26 (val)
            u26(true)
        end,
        {}
    )
    v8 = React.useCallback(
        function() -- Line: 107; upvalues: u26 (val)
            u26(false)
        end,
        {}
    )

    if FFlagFriendsCallingDebugTraceLua then
        local useEffect = React.useEffect
        local v9 = {callId, u15.status, u19, u18}

        useEffect(
            function()
                -- Line: 111
                -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
                -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval)
                -- upvalues: callId (val), u19 (val), u18 (val), u15 (val)
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.CallCard,
                    FriendsCallingTelemetryEvent.CallCardRendered,
                    FriendsCallingTelemetryEventType.CheckPoint,
                    callId,
                    {
                        cardSource = u19,
                        liveStatus = if u18 == nil then "none" else u18,
                        status = u15.status,
                    }
                )
            end,
            v9
        )
    end

    local v10 = if u16 == nil then v6 else nil
    local v11 = if not u17 then nil else u37
    local u122 = mapCallCard(u15, if not u17 then nil else if u16 ~= nil then nil else u45, v10, v11)
    local useEffect_2 = React.useEffect
    v10 = {callId, u15.status, u16}

    useEffect_2(
        function() -- Line: 132; upvalues: u26 (val)
            u26(false)
        end,
        v10
    )

    local onActivated = if u15.status ~= CallCardStatus.Ongoing then u63 else u122.onActivated

    if FFlagFriendsCallingDebugTraceLua and u122.onActivated ~= nil and onActivated ~= nil then
        local u161 = onActivated

        function onActivated()
            -- Line: 138
            -- upvalues: u161 (val), u63 (val), u45 (val), u37 (val), logFriendsCallingTelemetry (upval)
            -- upvalues: FriendsCallingTelemetrySurface (upval), FriendsCallingTelemetryEvent (upval)
            -- upvalues: FriendsCallingTelemetryEventType (upval), callId (val), u19 (val), conversationId (val)
            -- upvalues: u122 (val), u15 (val), u17 (val), u16 (val), u18 (val)
            local v1 = if u161 ~= u63 then
                if u161 ~= u45 then if u161 ~= u37 then "startCall" else "expand" else "answer"
            else
                "openDialog"
            logFriendsCallingTelemetry(
                FriendsCallingTelemetrySurface.CallCard,
                FriendsCallingTelemetryEvent.UserCallCardClicked,
                FriendsCallingTelemetryEventType.UserAction,
                callId,
                {
                    branch = v1,
                    cardSource = u19,
                    conversationId = conversationId,
                    description = u122.description,
                    durationSeconds = u15.durationSeconds,
                    enableJoin = u15.enableJoin,
                    hasLocalCall = u17,
                    hasOtherCall = u16 ~= nil,
                    isInitiator = u15.isInitiator,
                    isRinging = u122.isRinging,
                    liveStatus = if u18 == nil then "none" else u18,
                    status = u15.status,
                    title = u122.title,
                }
            )

            u161()
        end
    end

    local createElement = React.createElement
    v11 = {
        tag = "row align-y-center gap-small auto-y padding-x-medium padding-y-small bg-shift-400",
        Size = UDim2.fromOffset(200, 0),
        cornerRadius = u85,
    }
    v11.onActivated = if u122.onActivated == nil then nil else onActivated
    v11.testId = a1.testId
    local v12 = {
        Icon = React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                name = u122.icon,
                size = IconSize.Large,
                style = v2.Color.Content.Muted,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v13 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
                Text = u122.title,
            }
        ),
    }

    if u122.description == nil then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-xsmall size-full-0 auto-y"},
            {
                Description = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "shrink auto-xy text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
                        Text = u122.description,
                    }
                ),
                Ringing = if not u122.isRinging then
                    nil
                else
                    React.createElement(
                        RingingIndicator,
                        {LayoutOrder = 2}
                    ),
            }
        )
    end

    v13.Status = v1
    v12.Content = createElement_3(
        View,
        {LayoutOrder = 2, tag = "col fill auto-y"},
        v13
    )
    v12.Dialog = if not v4 then
        nil
    else
        React.createElement(
            CallDetailsDialog,
            {
                participantIds = a1.otherParticipantIds,
                isIncoming = u122.isRinging,
                onAccept = u45,
                onDecline = v5,
                onCall = v6,
                onClose = v8,
            }
        )

    return createElement(View, v11, v12)
end