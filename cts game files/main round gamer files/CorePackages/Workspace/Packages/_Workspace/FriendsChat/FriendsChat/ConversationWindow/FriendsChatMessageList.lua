-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatMessageList
-- Decompile time: 19.47 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)

require(Parent.Signals)

local ExpChatShared = require(Parent.ExpChatShared)
local useChatWindow = require(script.Parent.Parent.Bridge.useChatWindow)
local u27 = ExpChatShared.Logger:new(script.Name)

return function(a1) -- Line: 44; upvalues: useChatWindow (val), React (val), u27 (val); types: a1: table
    local v1 = useChatWindow()
    local v2 = React.useCallback(
        function() -- Line: 51; upvalues: u27 (upval)
            u27:warning("resetTargetChannel called on FriendsChatMessageList; not supported")
        end,
        {}
    )
    local v3 = React.useCallback(
        function() -- Line: 54; upvalues: u27 (upval)
            u27:warning("activateWhisperMode called on FriendsChatMessageList; not supported")
        end,
        {}
    )
    local u16 = React.useRef(nil)
    local onViewportAbsoluteSizeChanged = a1.onViewportAbsoluteSizeChanged
    local v4 = {onViewportAbsoluteSizeChanged}

    React.useEffect(
        function() -- Line: 63; upvalues: u16 (val), onViewportAbsoluteSizeChanged (val)
            local current = u16.current

            if current and onViewportAbsoluteSizeChanged then
                onViewportAbsoluteSizeChanged(current)
            end
        end,
        v4
    )

    local createElement = React.createElement
    v4 = {
        Name = "FriendsChatWindowSlot",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 1,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.fromScale(1, 0),
    }
    local v5 = {
        flex = React.createElement(
            "UIFlexItem",
            {FlexMode = Enum.UIFlexMode.Fill}
        ),
    }
    local createElement_3 = React.createElement
    local v6 = {
        Name = "FriendsChatMessageMask",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        GroupTransparency = 0,
        Size = UDim2.fromScale(1, 1),
    }
    v6[React.Change.AbsoluteSize] = a1.onViewportAbsoluteSizeChanged
    v6.ref = u16
    v5.messageMask = createElement_3(
        "CanvasGroup",
        v6,
        {
            fade = React.createElement(
                "UIGradient",
                {Rotation = 90, Transparency = a1.messageFadeSequence}
            ),
            window = React.createElement(
                v1,
                {
                    suppressBackground = true,
                    disableLineReporting = true,
                    size = UDim2.fromScale(1, 1),
                    isChannelBarVisible = a1.isChannelBarVisible,
                    scrollResetKey = "FriendsChat:" .. a1.conversationId,
                    scrollToTopOnReset = a1.scrollToTopOnReset,
                    onCanvasPositionChanged = a1.onCanvasPositionChanged,
                    contentTopPadding = a1.contentTopPadding,
                    messageComponentsSignal = a1.scrollViewChildrenSignal,
                    chatWindowSettings = a1.chatWindowSettings,
                    transparencyValue = a1.transparencyValue,
                    textTransparency = a1.textTransparency,
                    isSpatialUIEnabled = a1.isSpatialUIEnabled,
                    onHovered = a1.onHovered,
                    onUnhovered = a1.onUnhovered,
                    onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                    onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                    resetTargetChannel = v2,
                    activateWhisperMode = v3,
                }
            ),
        }
    )

    return createElement("Frame", v4, v5)
end