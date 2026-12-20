-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationCards.OsaContextCardOneToOne
-- Decompile time: 18.86 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local UserTile = require(Parent.UserTile).UserTile
local LayoutMode = require(Parent.UserTile).LayoutMode
local Skeleton = Foundation.Skeleton
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useFoundationPresence = require(AppChat.Hooks.useFoundationPresence)
local FFlagAppChatContextCardNameLoadingShimmer = require(AppChat.Flags.FFlagAppChatContextCardNameLoadingShimmer)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagAppChatDiscloseUpdateSecondVersion = SharedFlags.FFlagAppChatDiscloseUpdateSecondVersion

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 38
        -- upvalues: useTokens (val), useFoundationPresence (val), useLocalization (val)
        -- upvalues: FFlagAppChatDiscloseUpdateSecondVersion (val), UniversalAppPolicy (val)
        -- upvalues: FFlagAppChatContextCardNameLoadingShimmer (val), React (val), Foundation (val), Skeleton (val)
        -- upvalues: UserTile (val), LayoutMode (val), FFlagEnableBlackbirdCheck (val)
        -- upvalues: FFlagAppChatConsoleFocusFixes (val)
        -- types: a1: table
        local v1, v2, v3, v4
        local v5 = useTokens()
        local Size = v5.Size
        local v6 = useFoundationPresence(a1.userId)
        local v7 = useLocalization({
            firstInteractionWithThisPersonHeadingText = "Feature.Chat.Heading.FirstInteractionWithThisPerson",
            user = "Feature.Chat.Label.User",
            firstConversationWithThisUserHeadingText = if FFlagAppChatDiscloseUpdateSecondVersion then
                "Feature.Chat.Heading.FirstConversationWithThisUser"
            else
                "Feature.Chat.Heading.SafeChattingWithThisUser",
            firstConversationWithHeadingText = if FFlagAppChatDiscloseUpdateSecondVersion then
                {"Feature.Chat.Heading.FirstConversationWith", displayName = a1.displayName}
            else
                {"Feature.Chat.Heading.SafeChattingWithUsername", displayName = a1.displayName},
            firstInteractionWithHeadingText = {"Feature.Chat.Heading.FirstInteractionWith", displayName = a1.displayName},
            osaContextCardDescriptionText = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
                "Feature.Chat.Description.OSAContextCardDescription"
            else
                "Feature.Chat.Description.InlineContextCardDescription",
        })
        local firstConversationWithHeadingText = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
            v7.firstInteractionWithHeadingText
        else
            v7.firstConversationWithHeadingText
        local firstConversationWithThisUserHeadingText = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
            v7.firstInteractionWithThisPersonHeadingText
        else
            v7.firstConversationWithThisUserHeadingText

        if not FFlagAppChatContextCardNameLoadingShimmer then
            local v8

            if if not a1.displayName then
                not a1.hasError
            else
                if not a1.username then
                    not a1.hasError
                else
                    not a1.avatarThumbnail and not a1.hasError then
                return React.createElement(
                    Foundation.View,
                    {
                        tag = "size-full-0 auto-y",
                        sizeConstraint = {MaxSize = Vector2.new(700, 500)},
                    },
                    {
                        React.createElement(
                            Foundation.Skeleton,
                            {
                                Size = UDim2.new(1, 0, 0, 270),
                                radius = Foundation.Enums.Radius.Large,
                            }
                        ),
                    }
                )
            end

            local createElement_20 = React.createElement
            local View_8 = Foundation.View
            local v9 = {
                tag = "col align-x-center size-full-0 auto-y padding-xxlarge radius-large bg-shift-100 gap-xlarge",
                sizeConstraint = {MaxSize = Vector2.new(700, 500)},
            }
            local v10 = {}

            if not a1.hasError then
                local createElement_21 = React.createElement
                local View_9 = Foundation.View
                v1 = {
                    tag = "col auto-xy bg-action-subtle align-x-center gap-medium radius-large padding-small",
                    LayoutOrder = 1,
                    onActivated = a1.onAvatarActivated,
                }
                local v11 = {
                    AvatarCircle = React.createElement(
                        Foundation.View,
                        {tag = "size-1200-1200", LayoutOrder = 1},
                        {
                            React.createElement(
                                UserTile,
                                {
                                    dontTruncateTitle = true,
                                    userId = tostring(a1.userId),
                                    layoutMode = LayoutMode.compact,
                                    userPresenceType = v6.presence,
                                    onActivated = a1.onAvatarActivated,
                                    isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else a1.isRobloxSubscriber,
                                    selectable = if not FFlagAppChatConsoleFocusFixes then nil else false,
                                }
                            ),
                        }
                    ),
                }
                local createElement_24 = React.createElement
                local View_11 = Foundation.View
                v2 = {}
                local v12 = if not FFlagEnableBlackbirdCheck or not a1.isRobloxSubscriber then
                    React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy",
                            LayoutOrder = 1,
                            Text = a1.displayName,
                            fontStyle = v5.Typography.TitleMedium,
                            textStyle = v5.Color.Content.Emphasis,
                        }
                    )
                else
                    React.createElement(
                        Foundation.View,
                        {tag = "row auto-xy align-y-center gap-xsmall", LayoutOrder = 1},
                        {
                            Name = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "auto-xy",
                                    LayoutOrder = 1,
                                    Text = a1.displayName,
                                    fontStyle = v5.Typography.TitleMedium,
                                    textStyle = v5.Color.Content.Emphasis,
                                }
                            ),
                            Badge = React.createElement(
                                Foundation.Icon,
                                {
                                    LayoutOrder = 2,
                                    name = Foundation.Enums.IconName.RobloxPlus,
                                    size = Foundation.Enums.IconSize.Small,
                                    style = v5.Color.Content.Emphasis,
                                }
                            ),
                        }
                    )
                v2.DisplayName = v12
                v2.Username = React.createElement(
                    Foundation.Text,
                    {
                        tag = "auto-xy",
                        LayoutOrder = 2,
                        Text = a1.username,
                        fontStyle = v5.Typography.BodySmall,
                        textStyle = v5.Color.Content.Muted,
                    }
                )
                v11.AvatarTextContainer = createElement_24(
                    View_11,
                    {tag = "col auto-xy align-x-center", LayoutOrder = 2},
                    v2
                )
                v8 = createElement_21(View_9, v1, v11)
            else
                v8 = nil
            end

            v10.AvatarContainer = v8
            v10.TextContainer = React.createElement(
                Foundation.View,
                {tag = "col align-x-center auto-xy", LayoutOrder = 2, ref = a2},
                {
                    HeadingText = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-wrap",
                            LayoutOrder = 1,
                            Text = if not a1.hasError then
                                firstConversationWithHeadingText
                            else
                                firstConversationWithThisUserHeadingText,
                            fontStyle = v5.Typography.TitleLarge,
                            textStyle = v5.Color.Content.Emphasis,
                        }
                    ),
                    DescriptionText = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-wrap",
                            LayoutOrder = 2,
                            Text = v7.osaContextCardDescriptionText,
                            fontStyle = v5.Typography.BodyLarge,
                            textStyle = v5.Color.Content.Default,
                        }
                    ),
                }
            )

            return createElement_20(View_8, v9, v10)
        end

        local v13 = not a1.displayName and not a1.hasError
        local v14 = not a1.username and not a1.hasError
        local v15 = not a1.avatarThumbnail and not a1.hasError
        local createElement = React.createElement
        local View = Foundation.View
        local v16 = {
            tag = "col align-x-center size-full-0 auto-y padding-xxlarge radius-large bg-shift-100 gap-xlarge",
            sizeConstraint = {MaxSize = Vector2.new(700, 500)},
        }
        v1 = {}
        local createElement_2 = React.createElement
        local View_2 = Foundation.View
        local v17 = {
            tag = "col auto-xy bg-action-subtle align-x-center gap-medium radius-large padding-small",
            LayoutOrder = 1,
            onActivated = if v13 or v14 or v15 then nil else a1.onAvatarActivated,
        }
        local v18 = {}
        v2 = if not v15 then
            React.createElement(
                Foundation.View,
                {tag = "size-1200-1200", LayoutOrder = 1},
                {
                    React.createElement(
                        UserTile,
                        {
                            dontTruncateTitle = true,
                            userId = tostring(a1.userId),
                            layoutMode = LayoutMode.compact,
                            userPresenceType = v6.presence,
                            onActivated = a1.onAvatarActivated,
                            isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else a1.isRobloxSubscriber,
                            selectable = if not FFlagAppChatConsoleFocusFixes then nil else false,
                        }
                    ),
                }
            )
        else
            React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(0, Size.Size_1200, 0, Size.Size_1200),
                    radius = Foundation.Enums.Radius.Circle,
                }
            )
        v18.AvatarCircle = v2
        local createElement_6 = React.createElement
        local View_4 = Foundation.View
        local v19 = {}

        if v13 then
            v3 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(0, Size.Size_2500, 0, v5.Typography.TitleMedium.FontSize),
                    radius = Foundation.Enums.Radius.Large,
                }
            )
        elseif not FFlagEnableBlackbirdCheck or not a1.isRobloxSubscriber or a1.hasError then
            local createElement_11 = React.createElement
            local Text_2 = Foundation.Text
            v4 = {tag = "auto-xy", LayoutOrder = 1}
            local user = if not a1.hasError then a1.displayName else v7.user
            v4.Text = user
            v4.fontStyle = v5.Typography.TitleMedium
            v4.textStyle = v5.Color.Content.Emphasis
            v3 = createElement_11(Text_2, v4)
        else
            v3 = React.createElement(
                Foundation.View,
                {tag = "row auto-xy align-y-center gap-xsmall", LayoutOrder = 1},
                {
                    Name = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy",
                            LayoutOrder = 1,
                            Text = a1.displayName,
                            fontStyle = v5.Typography.TitleMedium,
                            textStyle = v5.Color.Content.Emphasis,
                        }
                    ),
                    Badge = React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 2,
                            name = Foundation.Enums.IconName.RobloxPlus,
                            size = Foundation.Enums.IconSize.Small,
                            style = v5.Color.Content.Emphasis,
                        }
                    ),
                }
            )
        end

        v19.DisplayName = v3

        if not v14 then
            local createElement_13 = React.createElement
            local Text_3 = Foundation.Text
            v4 = {tag = "auto-xy", LayoutOrder = 2}
            local user_2 = if not a1.hasError then a1.username else v7.user
            v4.Text = user_2
            v4.fontStyle = v5.Typography.BodySmall
            v4.textStyle = v5.Color.Content.Muted
            v3 = createElement_13(Text_3, v4)
        else
            v3 = React.createElement(
                Skeleton,
                {
                    LayoutOrder = 2,
                    Size = UDim2.new(0, Size.Size_2000, 0, v5.Typography.BodySmall.FontSize),
                    radius = Foundation.Enums.Radius.Large,
                }
            )
        end

        v19.Username = v3
        v18.AvatarTextContainer = createElement_6(
            View_4,
            {tag = "col auto-xy align-x-center gap-xxsmall", LayoutOrder = 2},
            v19
        )
        v1.AvatarContainer = createElement_2(View_2, v17, v18)
        local createElement_14 = React.createElement
        local View_6 = Foundation.View
        v18 = {}
        v2 = if not v13 then
            React.createElement(
                Foundation.Text,
                {
                    tag = "auto-xy text-wrap",
                    LayoutOrder = 1,
                    Text = if not a1.hasError then
                        firstConversationWithHeadingText
                    else
                        firstConversationWithThisUserHeadingText,
                    fontStyle = v5.Typography.TitleLarge,
                    textStyle = v5.Color.Content.Emphasis,
                }
            )
        else
            React.createElement(
                Skeleton,
                {
                    LayoutOrder = 1,
                    Size = UDim2.new(0, Size.Size_3000, 0, v5.Typography.TitleLarge.FontSize + v5.Gap.XXSmall),
                    radius = Foundation.Enums.Radius.Large,
                }
            )
        v18.HeadingText = v2
        v18.DescriptionText = React.createElement(
            Foundation.Text,
            {
                tag = "auto-xy text-wrap",
                LayoutOrder = 2,
                Text = v7.osaContextCardDescriptionText,
                fontStyle = v5.Typography.BodyLarge,
                textStyle = v5.Color.Content.Default,
            }
        )
        v1.TextContainer = createElement_14(
            View_6,
            {tag = "col align-x-center auto-xy", LayoutOrder = 2, ref = a2},
            v18
        )

        return createElement(View, v16, v1)
    end)
)