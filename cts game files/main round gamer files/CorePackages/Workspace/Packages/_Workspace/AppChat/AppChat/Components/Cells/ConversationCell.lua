-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.ConversationCell
-- Decompile time: 10.98 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Images = require(Parent.UIBlox).App.ImageSet.Images
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local useNavigation = require(Parent.Navigation).useNavigation
local EnumScreens = require(AppChat.EnumScreens)
local TestStyle = (require(AppChat.SocialLibraries)).Components.TestStyle
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local usePageTracker = require(Parent.PageLoadTracker).usePageTracker
local FFlagLuaAppEnableChatMilestones = require(Parent.SharedFlags).FFlagLuaAppEnableChatMilestones
local FFlagLuaAppEnablePageLoadTracker = require(Parent.SharedFlags).FFlagLuaAppEnablePageLoadTracker
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local useConversationAvatarPresenceImage = require(AppChat.Hooks.useConversationAvatarPresenceImage)
local PresenceBubbleCellStyled = require(script.Parent.PresenceBubbleCellStyled)
local FFlagAppChatServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatServerSideConversationSearch)
local u92 = {
    messageUnavailableKey = "Feature.Chat.Message.MessageUnavailable",
    boldTitle = true,
    childWidth = 0,
    isLoading = false,
    hideLeftAvatarPadding = false,
}
u92.Size = UDim2.new(1, 0, 1, 0)
u92.style = Cryo.Dictionary.join(
    TestStyle,
    {Tokens = {Color = {None = {}}}}
)

return React.memo(function(a1)
    -- Line: 68
    -- upvalues: Cryo (val), u92 (val), useIsUserPending (val), useIsInExperience (val)
    -- upvalues: useGetOneToOneFriendIdFromConversationId (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: useIsRobloxSubscriber (val), useConversationAvatarPresenceImage (val), FocusNavigationUtils (val)
    -- upvalues: useNavigation (val), FFlagLuaAppEnablePageLoadTracker (val), FFlagLuaAppEnableChatMilestones (val)
    -- upvalues: usePageTracker (val), React (val), FFlagAppChatServerSideConversationSearch (val), EnumScreens (val)
    -- upvalues: getConversationTitle (val), useLocalization (val), PresenceBubbleCellStyled (val), Images (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u92, a1)
    local conversation = u6.conversation
    local v1 = useIsUserPending(
        conversation or {}
    )
    local u15 = useIsInExperience()
    local v2 = useGetOneToOneFriendIdFromConversationId(conversation and conversation.id)
    local v3 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else v2)
    local v4 = useConversationAvatarPresenceImage(v2)
    local u36 = FocusNavigationUtils.useLastInputMode()
    local u38 = useNavigation()
    local u44 = nil

    if FFlagLuaAppEnablePageLoadTracker and FFlagLuaAppEnableChatMilestones then
        u44 = usePageTracker()
    end

    React.useEffect(
        function()
            -- Line: 88
            -- upvalues: FFlagLuaAppEnablePageLoadTracker (upval), FFlagLuaAppEnableChatMilestones (upval), u15 (val)
            -- upvalues: u44 (ref)
            if FFlagLuaAppEnablePageLoadTracker and FFlagLuaAppEnableChatMilestones and not u15 then
                u44:sendMilestone("main_cta_interactable")
            end
        end,
        {}
    )

    local u64 = FFlagAppChatServerSideConversationSearch

    if u64 then
        u64 = false

        if u6.conversation.isSearchResult == true then
            u64 = u6.onActivated ~= nil
        end
    end

    local useCallback = React.useCallback
    local v5 = {u6.onActivated, u6.conversation, u36, u38, u64}
    local v6 = useCallback(
        function() -- Line: 100; upvalues: u36 (val), u38 (val), u64 (val), EnumScreens (upval), u6 (val)
            if u36 == "Focus" and u38 and not u64 then
                u38.navigate(
                    EnumScreens.ChatConversation,
                    {navigatedWithFocus = true, conversationId = u6.conversation.id}
                )
                return
            end

            if u6.onActivated then
                u6.onActivated(u6.conversation)
            end
        end,
        v5
    )
    local v7 = getConversationTitle(conversation)
    local subTitleText = u6.subTitleText and u6.subTitleText:split("\n")
    local subTitleText_2 = subTitleText and subTitleText[1] or ""
    local v8 = useLocalization({subTitleText = u6.messageUnavailableKey})

    if v1 then
        subTitleText_2 = v8.subTitleText
    end

    local createElement = React.createElement
    local v9 = {
        boldTitle = u6.boldTitle,
        style = u6.style,
        childWidth = u6.childWidth,
        onActivated = v6,
        onCircleActivated = u6.onCircleActivated,
        subTitleText = subTitleText_2,
        subTitleTimestamp = u6.subTitleTimestamp,
    }
    v9.subTitleIcon = v1 and Images["icons/status/private_small"] or nil
    v9.secondaryTitleText = u6.secondaryTitleText
    v9.testId = if not FFlagDebugAppChatEnableDomLocators then nil else u6.testId
    v9.Size = u6.Size
    v9.isLoading = u6.isLoading
    v9.avatarCirclePresenceImage = v4
    v9.titleText = v7
    v9.thumbnails = conversation.thumbnails
    v9.conversationId = conversation.id
    v9.participants = if not FFlagAppChatServerSideConversationSearch then
        nil
    else
        if not conversation.isSearchResult then nil else conversation.participants
    v9.hideLeftAvatarPadding = u6.hideLeftAvatarPadding
    v9.paddingLeft = u6.paddingLeft
    v9.paddingRight = u6.paddingRight
    v9.isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v3

    return (createElement(
        PresenceBubbleCellStyled,
        v9,
        u6.children or {}
    ))
end)