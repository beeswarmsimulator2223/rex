-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.CallPip.ExpandedCallOverlay
-- Decompile time: 12.49 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local CallParticipantCard = require(FriendsCalling.Components.CallParticipant.CallParticipantCard)

require(FriendsCalling.Stores.GetFriendsCallingStore)

local passInputThrough = require(FriendsCalling.Utils.passInputThrough)
local FFlagFriendsCallingIncludeNameRingingState = require(FriendsCalling.Flags.FFlagFriendsCallingIncludeNameRingingState)
local FriendsCallingParticipantStatus = Enum.FriendsCallingParticipantStatus
local HeaderBar = Foundation.HeaderBar
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function useElapsedText(a1) -- Line: 43; upvalues: React (val); types: a1: number?
    local v1, u5 = React.useState(nil)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 45; upvalues: a1 (val), u5 (val)
            local tick

            if a1 == nil then
                u5(nil)
                return
            end

            local u4 = true

            function tick() -- Line: 51; upvalues: u4 (ref), a1 (upval), u5 (upval), tick (val)
                if not u4 then
                    return
                end

                local v1 = math.max(0, (math.floor((os.clock()) - a1)))
                u5(string.format("%02d:%02d", math.floor(v1 / 60), v1 % 60))
                task.delay(1, tick)
            end

            tick()

            return function() -- Line: 60; upvalues: u4 (ref)
                u4 = false
            end
        end,
        v2
    )

    return v1
end

return function(a1)
    -- Line: 67
    -- upvalues: FFlagFriendsCallingIncludeNameRingingState (val), useTokens (val)
    -- upvalues: FriendsCallingParticipantStatus (val), useElapsedText (val), React (val), View (val)
    -- upvalues: passInputThrough (val), HeaderBar (val), Text (val), CallParticipantCard (val), IconButton (val)
    -- upvalues: IconName (val), InputSize (val), Icon (val), IconSize (val)
    -- types: a1: table
    local v1 = a1.participants[1]
    local isRinging = a1.isRinging and not FFlagFriendsCallingIncludeNameRingingState
    local v2 = useTokens()
    local selfParticipant = a1.selfParticipant
    local u15 = false

    if selfParticipant ~= nil then
        u15 = selfParticipant.status == FriendsCallingParticipantStatus.Muted
    end

    local u19 = a1.callVolume == 0
    local v3 = useElapsedText(a1.connectedAt)
    local u27, v4 = React.useState(nil)
    local u32, v5 = React.useState(nil)
    local v6, u41 = React.useBinding(UDim2.fromScale(0, 0))
    local v7 = {u27, u32}

    React.useLayoutEffect(
        function() -- Line: 78; upvalues: u27 (val), u32 (val), u41 (val)
            if u27 ~= nil and u32 ~= nil then
                local u2 = u27
                local u3 = u32

                local function sync() -- Line: 84; upvalues: u3 (val), u2 (val), u41 (upval)
                    local v1 = u3.AbsolutePosition - u2.AbsolutePosition
                        + u3.AbsoluteSize / 2
                    u41(UDim2.fromOffset(v1.X, v1.Y))
                end

                local v1 = u3.AbsolutePosition - u2.AbsolutePosition + u3.AbsoluteSize / 2

                u41(UDim2.fromOffset(v1.X, v1.Y))

                local u25 = (u32:GetPropertyChangedSignal("AbsolutePosition")):Connect(sync)
                local u34 = (u32:GetPropertyChangedSignal("AbsoluteSize")):Connect(sync)

                return function() -- Line: 91; upvalues: u25 (val), u34 (val)
                    u25:Disconnect()
                    u34:Disconnect()
                end
            end
        end,
        v7
    )

    local createElement = React.createElement
    v7 = {
        ref = v4,
        tag = {
            ["size-full bg-surface-100"] = true,
            ["stroke-standard stroke-default radius-large clip"] = a1.hasRoundedCorners,
        },
    }
    local v8 = {}
    local createElement_2 = React.createElement
    local v9 = {
        tag = "col align-x-center size-full",
        testId = "friends-calling-pip-drag-target",
        padding = {top = UDim.new(0, a1.topPadding)},
        ref = a1.onDragInputTarget,
    }
    local v10 = {
        Header = React.createElement(
            View,
            {LayoutOrder = 1, tag = "size-full-0 auto-y", ref = passInputThrough},
            {
                Bar = React.createElement(
                    HeaderBar.Root,
                    {hasBackground = false, testId = "friends-calling-pip-header"},
                    {
                        Leading = React.createElement(
                            HeaderBar.Leading,
                            nil,
                            {
                                Spacer = React.createElement(
                                    View,
                                    {tag = "size-1000-1000", ref = v5}
                                ),
                            }
                        ),
                        Content = React.createElement(
                            HeaderBar.Content,
                            nil,
                            {
                                Titles = React.createElement(
                                    View,
                                    {tag = "col align-x-center auto-xy"},
                                    {
                                        Title = React.createElement(
                                            Text,
                                            {
                                                LayoutOrder = 1,
                                                tag = "auto-xy text-title-large content-emphasis",
                                                testId = "friends-calling-pip-title",
                                                Text = if v1 == nil then
                                                    if not isRinging then "" else "Ringing"
                                                else
                                                    v1.name,
                                            }
                                        ),
                                        Timer = if v3 == nil then
                                            nil
                                        else
                                            React.createElement(
                                                Text,
                                                {LayoutOrder = 2, tag = "auto-xy text-body-medium content-default", testId = "friends-calling-pip-timer", Text = v3}
                                            ),
                                    }
                                ),
                            }
                        ),
                        Trailing = React.createElement(
                            HeaderBar.Trailing,
                            nil,
                            {
                                Spacer = React.createElement(
                                    View,
                                    {tag = "size-1000-1000"}
                                ),
                            }
                        ),
                    }
                ),
            }
        ),
        Body = React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "fill size-full-0 padding-x-xlarge padding-bottom-xxlarge",
                ref = passInputThrough,
            },
            {
                PlayerCard = if v1 == nil then
                    nil
                else
                    React.createElement(
                        CallParticipantCard,
                        {
                            testId = "friends-calling-pip-player-card",
                            userId = v1.userId,
                            name = v1.name,
                            statusText = v1.statusText,
                            isMuted = v1.isMuted,
                            isSpeaking = v1.isSpeaking,
                            isDimmed = v1.isDimmed,
                            showStatusAnimation = v1.showStatusAnimation,
                        }
                    ),
            }
        ),
    }
    local createElement_14 = React.createElement
    local v11 = {}
    local createElement_15 = React.createElement
    local v12 = {
        Message = if not a1.onOpenChat then
            nil
        else
            React.createElement(
                IconButton,
                {
                    LayoutOrder = 1,
                    isCircular = true,
                    testId = "friends-calling-pip-message",
                    icon = IconName.SpeechBubbleAlignCenter,
                    onActivated = a1.onOpenChat,
                    size = InputSize.Large,
                }
            ),
    }
    local createElement_17 = React.createElement
    local v13 = {LayoutOrder = 2, isCircular = true, testId = "friends-calling-pip-speaker"}
    local HeadphonesSlash = if not u19 then IconName.Headphones else IconName.HeadphonesSlash
    v13.icon = HeadphonesSlash

    function v13.onActivated() -- Line: 194; upvalues: a1 (val), u19 (val)
        a1.onToggleConversationAudio(not u19)
    end

    v13.size = InputSize.Large
    v12.Speaker = createElement_17(IconButton, v13)
    local createElement_18 = React.createElement
    v13 = {LayoutOrder = 3, isCircular = true, testId = "friends-calling-pip-microphone"}
    local MicrophoneSlash = if not u15 then IconName.Microphone else IconName.MicrophoneSlash
    v13.icon = MicrophoneSlash

    function v13.onActivated() -- Line: 204; upvalues: a1 (val), u15 (val)
        a1.onToggleMicrophone(not u15)
    end

    v13.size = InputSize.Large
    v12.Microphone = createElement_18(IconButton, v13)
    v12.EndCall = React.createElement(
        View,
        {
            LayoutOrder = 4,
            tag = "align-x-center align-y-center size-1200-1200 radius-circle bg-system-alert",
            testId = "friends-calling-pip-end-call",
            onActivated = a1.onEndCall,
        },
        {
            Icon = React.createElement(
                Icon,
                {
                    name = IconName.X,
                    ref = passInputThrough,
                    size = IconSize.Medium,
                    style = v2.Color.Extended.White.White_100,
                }
            ),
        }
    )
    v11.Pill = createElement_15(
        View,
        {tag = "row align-y-center gap-medium auto-xy padding-medium radius-circle bg-over-media-0"},
        v12
    )
    v10.Actions = createElement_14(
        View,
        {LayoutOrder = 3, tag = "auto-xy padding-x-xlarge padding-bottom-xlarge"},
        v11
    )
    v8.Stack = createElement_2(View, v9, v10)
    v8.Collapse = React.createElement(
        IconButton,
        {
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = v6,
            icon = IconName.TwoArrowsToCenter,
            onActivated = a1.onCollapse,
        }
    )

    return createElement(View, v7, v8)
end