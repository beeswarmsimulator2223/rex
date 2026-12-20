-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.HeaderBar.FriendsChatConversationHeaderBar
-- Decompile time: 12.62 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local useInterpolatedClientSettings = require(Parent.ExpChatIntegration.useInterpolatedClientSettings)
local useChatWindowSettings = require(Parent.ExpChatIntegration.useChatWindowSettings)
local FFlagFriendsChatAddTopBarDivider = require(script.Parent.Parent.Flags.FFlagFriendsChatAddTopBarDivider)
local FriendsChatFacePile = require(script.Parent.FriendsChatFacePile)
local resolveFade = require(script.Parent.Parent.Utils.resolveFade)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingAlwaysShowCallButton = SharedFlags.FFlagFriendsCallingAlwaysShowCallButton
local FFlagFriendsCallingDebugTraceLua = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local useIsCallButtonEligible = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(Parent.AppChat.useIsCallButtonEligible)
local useIsCallButtonDisabled = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(Parent.FriendsCalling.useIsCallButtonDisabled)
local startConversationCall = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    require(Parent.AppChat.startConversationCall)
local FFlagFriendsCallingBugBashReportInChat = require(Parent.FriendsCalling.FFlagFriendsCallingBugBashReportInChat)
local BugBashReportButton = if not FFlagFriendsCallingBugBashReportInChat then
    nil
else
    require(Parent.FriendsCalling.BugBashReportButton)
local View = Foundation.View
local Divider = Foundation.Divider
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonSize = Foundation.Enums.ButtonSize
local InputSize = Foundation.Enums.InputSize
local useTokens = Foundation.Hooks.useTokens
local u110 = ExpChatShared.Logger:new(script.Name)

return function(a1)
    -- Line: 102
    -- upvalues: useTokens (val), useChatWindowSettings (val), React (val), useInterpolatedClientSettings (val)
    -- upvalues: u110 (val), FFlagFriendsCallingClientGate_DEV (val), useIsCallButtonEligible (val)
    -- upvalues: useIsCallButtonDisabled (val), startConversationCall (val), FFlagFriendsCallingDebugTraceLua (val)
    -- upvalues: FriendsCallingTelemetrySurface (val), FFlagFriendsCallingAlwaysShowCallButton (val), resolveFade (val)
    -- upvalues: View (val), IconButton (val), IconName (val), ButtonVariant (val), ButtonSize (val)
    -- upvalues: FriendsChatFacePile (val), InputSize (val), FFlagFriendsCallingBugBashReportInChat (val)
    -- upvalues: BugBashReportButton (val), FFlagFriendsChatAddTopBarDivider (val), Divider (val)
    -- types: a1: table
    local v1
    local u2 = useTokens()
    local u4 = useChatWindowSettings()
    local v2 = {u4}
    local v3 = React.useMemo(
        function() -- Line: 105; upvalues: u4 (val)
            return {
                BackgroundColor3 = u4.ChatWindowBackgroundColor3,
                BackgroundTransparency = u4.ChatWindowBackgroundTransparency,
            }
        end,
        v2
    )
    local chatWindowSettings = a1.chatWindowSettings
    v2 = useInterpolatedClientSettings(chatWindowSettings or v3)
    local FontFace = if not chatWindowSettings then nil else chatWindowSettings.FontFace
    local v4 = {u2, FontFace}
    local v5 = React.useMemo(
        function() -- Line: 123; upvalues: FontFace (val), u2 (val)
            if FontFace == nil then
                return nil
            end

            local v1 = table.clone(u2.Typography.TitleMedium)
            v1.Font = if typeof(FontFace) ~= "Font" then
                FontFace
            else
                Font.new(FontFace.Family, Enum.FontWeight.Bold, FontFace.Style)

            return {title = v1}
        end,
        v4
    )
    local onBack = a1.onBack
    local v6 = {onBack}
    v4 = React.useCallback(
        function() -- Line: 141; upvalues: u110 (upval), onBack (val)
            u110:info("Back button activated")

            if onBack then
                onBack()
            end
        end,
        v6
    )
    local u37 = React.useRef(nil)
    local useEffect = React.useEffect
    local v7 = {a1.onAbsoluteSizeChanged}

    useEffect(
        function() -- Line: 149; upvalues: u37 (val), a1 (val)
            local current = u37.current

            if current and a1.onAbsoluteSizeChanged then
                a1.onAbsoluteSizeChanged(current)
            end
        end,
        v7
    )

    local conversationId = a1.conversationId
    local v8 = if not FFlagFriendsCallingClientGate_DEV then
        false
    else
        if not useIsCallButtonEligible then false else useIsCallButtonEligible(conversationId)
    v7 = if not FFlagFriendsCallingClientGate_DEV then false else useIsCallButtonDisabled()

    if startConversationCall == nil then
        v1 = nil
    else
        local v9 = {conversationId}
        v1 = React.useCallback(
            function()
                -- Line: 165
                -- upvalues: conversationId (val), startConversationCall (upval)
                -- upvalues: FFlagFriendsCallingDebugTraceLua (upval), FriendsCallingTelemetrySurface (upval)
                if conversationId == nil then
                    return
                end

                startConversationCall(conversationId, if not FFlagFriendsCallingDebugTraceLua then nil else FriendsCallingTelemetrySurface.FriendsChatConversationHeaderBar)
            end,
            v9
        )
    end

    local v10 = FFlagFriendsCallingClientGate_DEV

    if v10 then
        v10 = false

        if conversationId ~= nil then
            v10 = if v8 then v1 ~= nil else FFlagFriendsCallingAlwaysShowCallButton and v1 ~= nil
        end
    end

    local createElement = React.createElement
    local v11 = {Name = "FriendsChatConversationHeaderBar"}
    local BackgroundColor3 = v2.BackgroundColor3 or u2.Color.Surface.Surface_0.Color3
    v11.BackgroundColor3 = BackgroundColor3
    v11.BackgroundTransparency = if not a1.suppressBackground then
        resolveFade(v2.BackgroundTransparency, a1.transparencyValue)
    else
        1
    v11.Active = if a1.interactable ~= nil then a1.interactable else true
    v11.BorderSizePixel = 0
    v11.AutomaticSize = Enum.AutomaticSize.Y
    v11.Size = UDim2.new(1, 0, 0, 0)
    v11.LayoutOrder = a1.layoutOrder
    v11.ZIndex = a1.zIndex
    v11[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v11[React.Event.MouseEnter] = a1.onHovered
    v11[React.Event.MouseLeave] = a1.onUnhovered
    v11.ref = u37
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        Name = "FriendsChatConversationHeaderContent",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        GroupTransparency = resolveFade(0, a1.transparencyValue),
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        Interactable = a1.interactable,
        ZIndex = a1.zIndex,
    }
    local v14 = {}
    local createElement_3 = React.createElement
    local v15 = {
        BackButton = React.createElement(
            IconButton,
            {
                testId = "friends-chat-back-button",
                LayoutOrder = 1,
                icon = IconName.ChevronLargeLeft,
                variant = ButtonVariant.Utility,
                size = ButtonSize.XSmall,
                onActivated = v4,
                ref = a1.backButtonRef,
            }
        ),
    }
    v15.FacePileContainer = React.createElement(
        View,
        {tag = "fill size-0-800", LayoutOrder = 2},
        {
            FacePile = React.createElement(
                FriendsChatFacePile,
                {
                    participantUserIds = a1.participantUserIds,
                    localUserId = a1.localUserId,
                    titleText = a1.titleText,
                    titleStyle = if not v5 then nil else v5.title,
                    onActivated = a1.onActivated,
                    selectable = if a1.onActivated == nil then nil else true,
                }
            ),
        }
    )
    v15.CallButton = if not FFlagFriendsCallingClientGate_DEV or not conversationId then
        nil
    else
        if v8 then
            if not v1 then
                nil
            else
                React.createElement(
                    IconButton,
                    {
                        isCircular = true,
                        testId = "friends-chat-call-button",
                        LayoutOrder = 3,
                        icon = IconName.Phone,
                        size = InputSize.Small,
                        onActivated = v1,
                        isDisabled = v7 or FFlagFriendsCallingAlwaysShowCallButton and not v8,
                    }
                )
        else
            if not FFlagFriendsCallingAlwaysShowCallButton or not v1 then
                nil
            else
                React.createElement(
                    IconButton,
                    {
                        isCircular = true,
                        testId = "friends-chat-call-button",
                        LayoutOrder = 3,
                        icon = IconName.Phone,
                        size = InputSize.Small,
                        onActivated = v1,
                        isDisabled = v7 or FFlagFriendsCallingAlwaysShowCallButton and not v8,
                    }
                )
    v15.BugBashReport = if not FFlagFriendsCallingBugBashReportInChat
        or not BugBashReportButton or not v10 then
        nil
    else
        React.createElement(
            BugBashReportButton,
            {testId = "friends-chat-bug-bash-button", LayoutOrder = 4, size = InputSize.Small}
        )
    v14.Row = createElement_3(
        View,
        {tag = "row align-y-center gap-small size-full-0 auto-y padding-x-small padding-y-small"},
        v15
    )
    v14.BottomDivider = if not FFlagFriendsChatAddTopBarDivider then
        nil
    else
        React.createElement(
            Divider,
            {
                Position = UDim2.new(0, 0, 1, -1),
                Size = UDim2.new(1, 0, 0, 1),
                ZIndex = a1.zIndex,
            }
        )
    v12.Content = createElement_2("CanvasGroup", v13, v14)

    return createElement("Frame", v11, v12)
end