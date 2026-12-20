-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PendingState.PendingStateConversationPage
-- Decompile time: 5.23 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local ConversationExitType = require(AppChat.Analytics.Enums.ConversationExitType)
local PendingStateIndicator = require(script.Parent.PendingStateIndicator)
local PendingStateModalContainer = require(script.Parent.PendingStateModalContainer)
local u41 = {
    topBarHeight = 0,
    networkErrorText = "PLACEHOLDER There was a network error, please try again later",
    shouldShowPhoneVerificationUpsell = false,
    shouldShowIneligibleModal = false,
}

function u41.onConversationUnmount(a1) -- Line: 46
end

function u41.navigateToToast(a1) -- Line: 47
end

function u41.navigateBack() -- Line: 48
end

return memo(function(a1)
    -- Line: 56
    -- upvalues: Cryo (val), u41 (val), useStyle (val), useState (val), useCallback (val), useRef (val)
    -- upvalues: ConversationExitType (val), useEffect (val), React (val), PendingStateIndicator (val)
    -- upvalues: PendingStateModalContainer (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u41, a1)
    local v1 = useStyle()
    local v2 = u6.style or v1
    local v3, u14 = useState(0)
    local v4 = {u14}
    local v5 = useCallback(
        function(a1) -- Line: 62; upvalues: u14 (val)
            u14(a1)
        end,
        v4
    )
    local v6 = {u6.navigateToToast, u6.networkErrorText}
    local v7 = useCallback(
        function() -- Line: 66; upvalues: u6 (val)
            u6.navigateToToast({toastProps = {toastContent = {toastTitle = u6.networkErrorText}}})
        end,
        v6
    )
    local u29 = useRef(ConversationExitType.Default)
    local v8 = {u6.wideMode, u6.navigateBack}
    v6 = useCallback(
        function(a1, a2, a3) -- Line: 78; upvalues: u6 (val), u29 (val), ConversationExitType (upval)
            if not u6.wideMode and a2 == Enum.SwipeDirection.Right and a3 == 1 then
                u29.current = ConversationExitType.SwipedRight
                u6.navigateBack()
            end
        end,
        v8
    )

    useEffect(
        function() -- Line: 85; upvalues: u6 (val), u29 (val), ConversationExitType (upval)
            return function() -- Line: 86; upvalues: u6 (upval), u29 (upval), ConversationExitType (upval)
                u6.onConversationUnmount(u29.current)

                u29.current = ConversationExitType.Default
            end
        end,
        {}
    )

    return React.createElement(
        "TextButton",
        {
            BackgroundColor3 = v2.Theme.BackgroundDefault.Color,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Transparency = v2.Tokens.Color.None.Transparency,
            Text = "",
            LayoutOrder = u6.layoutOrder,
            [React.Event.TouchSwipe] = v6,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            PendingStateIndicator = React.createElement(
                PendingStateIndicator,
                {layoutOrder = 1, size = UDim2.new(1, 0, 1, -v3)}
            ),
            ConversationBottomModal = React.createElement(
                PendingStateModalContainer,
                {
                    layoutOrder = 2,
                    conversationId = u6.conversationId,
                    showNetworkErrorToast = v7,
                    onHeightChanged = v5,
                }
            ),
        }
    )
end)