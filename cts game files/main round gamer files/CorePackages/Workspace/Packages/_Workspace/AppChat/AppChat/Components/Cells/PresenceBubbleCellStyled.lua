-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.PresenceBubbleCellStyled
-- Decompile time: 4.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)

require(Parent.UIBlox)

local SocialLibraries = require(AppChat.SocialLibraries)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatRemoveConversationListDivider = require(AppChat.Flags.FFlagAppChatRemoveConversationListDivider)
local PresenceBubbleCell = require(script.Parent.PresenceBubbleCell)
local TestStyle = SocialLibraries.Components.TestStyle
local u38 = {
    titleText = "TestUser",
    childWidth = 0,
    boldTitle = true,
    isLoading = false,
    hideLeftAvatarPadding = false,
    paddingLeft = 0,
    paddingRight = 0,
}
u38.Size = UDim2.new(1, 0, 1, 0)
u38.thumbnails = {}
u38.style = Cryo.Dictionary.join(
    TestStyle,
    {Tokens = {Color = {None = {}}}}
)
u38.showDivider = not FFlagAppChatRemoveConversationListDivider

return React.memo(function(a1)
    -- Line: 75
    -- upvalues: useTokens (val), Cryo (val), u38 (val), React (val), PresenceBubbleCell (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = Cryo.Dictionary.join(u38, a1)
    local style = v2.style
    local Theme = style.Theme
    local Font = style.Font
    local v3 = type(v2.avatarCirclePresenceImage) == "table"
    local createElement = React.createElement
    local v4 = {
        childWidth = v2.childWidth,
        titleText = v2.titleText,
        secondaryTitleText = v2.secondaryTitleText,
        subTitleText = v2.subTitleText,
        subTitleTimestamp = v2.subTitleTimestamp,
        subTitleIcon = v2.subTitleIcon,
        testId = if not FFlagDebugAppChatEnableDomLocators then nil else v2.testId,
        avatarCirclePresenceImage = v2.avatarCirclePresenceImage,
        thumbnails = v2.thumbnails,
        onActivated = v2.onActivated,
        onCircleActivated = v2.onCircleActivated,
        Size = v2.Size,
        isLoading = v2.isLoading,
        showNewPresenceImage = v3,
        conversationId = v2.conversationId,
        participants = v2.participants,
        BackgroundColor3 = Theme.BackgroundDefault.Color,
        BackgroundTransparency = style.Tokens.Color.None.Transparency,
        onPressedBackgroundColor3 = Theme.BackgroundOnPress.Color,
        onPressedBackgroundTransparency = Theme.BackgroundOnPress.Transparency,
        avatarCircleBackgroundColor3 = Theme.PlaceHolder.Color,
        avatarCircleDividerColor3 = Theme.PlaceHolder.Color,
        avatarCirclePresenceImageColor3 = if not v3 then nil else Theme.OnlineStatus.Color,
        avatarCirclePresenceImageTransparency = if not v3 then nil else Theme.OnlineStatus.Transparency,
        subTitleTextFont = v1.Typography.BodySmall.Font,
        subTitleTextTransparency = Theme.TextDefault.Transparency,
        subTitleTextColor3 = Theme.TextDefault.Color,
        subTitleTextSize = Font.CaptionBody.RelativeSize * Font.BaseSize,
        subTitleIconColor3 = style.Theme.IconDefault.Color,
        subTitleIconTransparency = style.Theme.IconDefault.Transparency,
        titleFont = v1.Typography.TitleLarge.Font,
    }
    local Transparency_2 = if v2.boldTitle then
        Theme.TextEmphasis.Transparency
    else
        Theme.TextDefault.Transparency
    v4.titleTextTransparency = Transparency_2
    local Color_2 = if v2.boldTitle then
        Theme.TextEmphasis.Color
    else
        Theme.TextDefault.Color
    v4.titleTextColor3 = Color_2
    v4.titleTextSize = Font.Header2.RelativeSize * Font.BaseSize
    v4.secondaryTitleFont = v1.Typography.TitleLarge.Font
    v4.secondaryTitleTextTransparency = Theme.TextMuted.Transparency
    v4.secondaryTitleTextColor3 = Theme.TextMuted.Color
    v4.secondaryTitleTextSize = Font.Header2.RelativeSize * Font.BaseSize
    v4.showDivider = v2.showDivider
    v4.dividerTransparency = Theme.Divider.Transparency
    v4.dividerColor3 = Theme.Divider.Color
    v4.avatarCircleSize = v1.Size.Size_1000
    v4.avatarCircleCellWidth = v1.Size.Size_1200
    v4.hideLeftAvatarPadding = v2.hideLeftAvatarPadding
    v4.paddingLeft = v2.paddingLeft
    v4.paddingRight = v2.paddingRight
    v4.isRobloxSubscriber = v2.isRobloxSubscriber

    return createElement(
        PresenceBubbleCell,
        v4,
        v2.children or {}
    )
end)