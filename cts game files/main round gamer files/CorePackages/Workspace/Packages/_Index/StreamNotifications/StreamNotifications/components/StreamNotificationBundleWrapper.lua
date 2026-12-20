-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.StreamNotificationBundleWrapper
-- Decompile time: 61.26 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local components = StreamNotifications.components
local Parent = StreamNotifications.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local constants = require(StreamNotifications.constants)
local ReactOtter = require(Parent.ReactOtter)
local NotificationsCommon = require(Parent.NotificationsCommon)
local StreamNotificationAnimationWrapper = require(components.StreamNotificationAnimationWrapper)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NotificationHelper = NotificationsCommon.NotificationHelper
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local u47 = Images["icons/actions/truncationExpand"]
local u48 = Images["icons/actions/truncationCollapse"]
local u52 = UDim.new(0, 12)
local u56 = UDim.new(0, 24)
local u58 = constants.DefaultPadding * 4
local u62 = UDim2.fromOffset(24, 24)
local EventStream = require(StreamNotifications.analytics.analyticsService).EventStream
local analyticsConstants = require(StreamNotifications.analytics.analyticsConstants)
local u72 = {stiffness = 207, damping = 24, mass = 1}

return function(a1)
    -- Line: 57
    -- upvalues: useStyle (val), useTokens (val), normalizeFontFace (val), React (val), ReactOtter (val)
    -- upvalues: useLocalization (val), constants (val), NotificationHelper (val), EventStream (val)
    -- upvalues: analyticsConstants (val), u72 (val), StreamNotificationAnimationWrapper (val), u52 (val), u56 (val)
    -- upvalues: ImageSetLabel (val), u62 (val), u48 (val), u58 (val), u47 (val)
    -- types: a1: table
    local u2 = useStyle()
    local v1 = useTokens()
    local u9 = normalizeFontFace(v1.Typography.TitleMedium.Font)
    local FontSize = v1.Typography.TitleMedium.FontSize
    local u16, u17 = React.useState(true)
    local u21, u22 = React.useState(74)
    local u26, u27 = React.useState(true)
    local u31, u32 = ReactOtter.useAnimatedBinding({shadowHeight = 0, shadowWidth = 1})
    local u41 = useLocalization({
        moreText = constants.Text.ShowMoreKey,
        lessText = constants.Text.ShowLessKey,
    })
    local u45 = React.useCallback(function(a1, a2)
        -- Line: 80
        -- upvalues: u16 (val), u22 (val)
        -- types: a1: number, a2: number
        if a1 == 1 and u16 then
            u22(a2)
        end
    end)

    local function u46(a1) -- Line: 86
        local v1 = {}

        for i, j in a1 do
            if j.id then
                table.insert(v1, j.id)
            end
        end

        return v1
    end

    local function u47_2()
        -- Line: 96
        -- upvalues: u17 (val), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval), a1 (val)
        -- upvalues: u46 (val)
        u17(function(a1_2)
            -- Line: 97
            -- upvalues: NotificationHelper (upval), EventStream (upval), analyticsConstants (upval), a1 (upval)
            -- upvalues: u46 (upval)
            local fireEvent = NotificationHelper.fireEvent
            local click = analyticsConstants.Context.click
            local bundleOpened = if not a1_2 then
                analyticsConstants.EventNames.bundleClosed
            else
                analyticsConstants.EventNames.bundleOpened
            local v1 = {
                bundleKey = a1.notifications[1].content.bundleKey or nil,
                totalNotifications = #a1.notifications or nil,
                notificationIds = u46(a1.notifications) or nil,
            }

            fireEvent(EventStream, click, bundleOpened, v1)

            if a1_2 then
                for i, j in a1.notifications do
                    NotificationHelper.fireEvent(
                        EventStream,
                        analyticsConstants.Context.seen,
                        analyticsConstants.EventNames.notificationViewed,
                        {
                            notificationId = j.id or nil,
                            notificationType = j.content.notificationType or nil,
                            bundlePosition = i,
                            bundleKey = j.content.bundleKey or nil,
                            clientEventsPayload = j.content.clientEventsPayload or nil,
                        }
                    )
                end
            end

            return not a1_2
        end)
    end

    local v2 = {u16}

    React.useEffect(
        function() -- Line: 135; upvalues: u32 (val), ReactOtter (upval), u16 (val), u72 (upval)
            local v1 = {}
            local v2 = if not u16 then 1 else 0
            v1.shadowHeight = ReactOtter.spring(v2, u72)
            v2 = if not u16 then 0 else 1
            v1.shadowWidth = ReactOtter.spring(v2, u72)

            u32(v1)
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {a1.notifications}

    useEffect_2(
        function() -- Line: 143; upvalues: u27 (val), a1 (val)
            u27(#a1.notifications > 1)
        end,
        v2
    )

    return (React.useMemo(
        function()
            -- Line: 148
            -- upvalues: a1 (val), u16 (val), u26 (val), React (upval), StreamNotificationAnimationWrapper (upval)
            -- upvalues: u45 (val), u31 (val), u21 (val), constants (upval), u2 (val), u52 (upval), u9 (val)
            -- upvalues: FontSize (val), u47_2 (val), u56 (upval), u41 (val), ImageSetLabel (upval), u62 (upval)
            -- upvalues: u48 (upval), u58 (upval), u47 (upval)
            local createElement_28, id, v1, v2, v3, v4
            local v5 = {}

            for i, v in ipairs(a1.notifications) do
                v3 = false
                v4 = if not a1.impressionMetadataByNotificationId then
                    nil
                else
                    a1.impressionMetadataByNotificationId[v.id]

                if u16 and u26 then
                    v3 = true
                end

                id = v.id
                createElement_28 = React.createElement
                v1 = {
                    layoutOrder = i,
                    notification = v,
                    finishDismissNotification = a1.finishDismissNotification,
                    handleActions = a1.handleActions,
                    openMetaActions = a1.openMetaActions,
                    onHeightChange = u45,
                    collapsed = v3,
                    impressionsTag = a1.impressionsTag,
                }
                v1.impressionIndex = v4 and v4.impressionIndex or nil
                v5[id] = (createElement_28(StreamNotificationAnimationWrapper, v1))
            end

            local createElement = React.createElement
            local v6 = {}
            local v7 = if u16 then
                UDim.new(0, 0)
            else
                if not u26 then UDim.new(0, 0) else UDim.new(0, 40)
            v6.PaddingTop = v7
            v5.UIPadding = createElement("UIPadding", v6)
            v5.UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            )
            v5.Shadow1 = if not u16 or not u26 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = u31:map(function(a1)
                            -- Line: 188
                            -- upvalues: u21 (upval), constants (upval)
                            -- types: a1: table
                            return UDim2.new(1, 0, 0, a1.shadowHeight * u21 + constants.DefaultPadding)
                        end),
                        LayoutOrder = #a1.notifications + 1,
                        ZIndex = -(#a1.notifications + 1),
                    },
                    {
                        React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 0,
                                BorderSizePixel = 0,
                                Size = u31:map(function(a1)
                                    -- Line: 197
                                    -- upvalues: constants (upval), u21 (upval)
                                    -- types: a1: table
                                    return UDim2.new(1, -(constants.DefaultPadding * 4 * a1.shadowWidth), 0, u21 - constants.DefaultPadding)
                                end),
                                BackgroundColor3 = u2.Theme.BackgroundDefault.Color,
                                Position = UDim2.new(0.5, 0, 0, 0),
                                AnchorPoint = Vector2.new(0.5, 0),
                            },
                            {
                                UICorner = React.createElement(
                                    "UICorner",
                                    {CornerRadius = u52}
                                ),
                            }
                        ),
                    }
                )
            v5.Shadow2 = if not u16 or not u26 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = u31:map(function(a1)
                            -- Line: 222
                            -- upvalues: u21 (upval), constants (upval)
                            -- types: a1: table
                            return UDim2.new(1, 0, 0, a1.shadowHeight * u21 + constants.DefaultPadding * 2)
                        end),
                        LayoutOrder = #a1.notifications + 2,
                        ZIndex = -(#a1.notifications + 2),
                    },
                    {
                        React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 0,
                                BorderSizePixel = 0,
                                Size = u31:map(function(a1)
                                    -- Line: 231
                                    -- upvalues: constants (upval), u21 (upval)
                                    -- types: a1: table
                                    return UDim2.new(1, -(constants.DefaultPadding * 6 * a1.shadowWidth), 0, u21 - constants.DefaultPadding)
                                end),
                                BackgroundColor3 = u2.Theme.BackgroundContrast.Color,
                                Position = UDim2.new(0.5, 0, 0, 0),
                                AnchorPoint = Vector2.new(0.5, 0),
                            },
                            {
                                UICorner = React.createElement(
                                    "UICorner",
                                    {CornerRadius = u52}
                                ),
                            }
                        ),
                    }
                )
            local createElement_9 = React.createElement
            v6 = {
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = a1.layoutOrder,
            }
            v7 = {}
            local createElement_10 = React.createElement
            v4 = {}
            local v8 = if not u16 then
                UDim.new(0, 0)
            else
                if not u26 then UDim.new(0, 0) else UDim.new(0, constants.DefaultPadding)
            v4.PaddingBottom = v8
            v7.UIPadding = createElement_10("UIPadding", v4)
            v7.ShowLessButton = if u16 or not u26 then
                nil
            else
                React.createElement(
                    "TextButton",
                    {
                        Size = UDim2.new(0, 160, 0, 40),
                        Text = "",
                        FontFace = u9,
                        TextSize = FontSize,
                        [React.Event.Activated] = u47_2,
                        ["BackgroundTransparency"] = 1,
                        ["BackgroundColor3"] = u2.Theme.BackgroundMuted.Color,
                        ["AutoButtonColor"] = false,
                        ["LayoutOrder"] = 1,
                        ["ZIndex"] = 4,
                        ["Position"] = UDim2.new(1, 0, 0, 0),
                        ["AnchorPoint"] = Vector2.new(1, 0),
                        ["BorderSizePixel"] = 0,
                    },
                    {
                        React.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 0,
                                ZIndex = 10,
                                BorderSizePixel = 0,
                                Size = UDim2.new(1, -constants.DefaultPadding, 1, -constants.DefaultPadding),
                                BackgroundColor3 = u2.Theme.BackgroundContrast.Color,
                                Position = UDim2.new(1, -constants.DefaultPadding, 0, 0),
                                AnchorPoint = Vector2.new(1, 0),
                            },
                            {
                                UICorner = React.createElement(
                                    "UICorner",
                                    {CornerRadius = u56}
                                ),
                                ShowLessTextAndIconFrame = React.createElement(
                                    "Frame",
                                    {
                                        BorderSizePixel = 0,
                                        BackgroundTransparency = 1,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                        Position = UDim2.new(0.5, 0, 0.5, 0),
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                    },
                                    {
                                        UIListLayout = React.createElement(
                                            "UIListLayout",
                                            {
                                                FillDirection = Enum.FillDirection.Horizontal,
                                                SortOrder = Enum.SortOrder.LayoutOrder,
                                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                            }
                                        ),
                                        ShowLessText = React.createElement(
                                            "TextLabel",
                                            {
                                                LayoutOrder = 1,
                                                BackgroundTransparency = 1,
                                                Text = u41 and u41.lessText,
                                                FontFace = u9,
                                                TextSize = FontSize,
                                                TextColor3 = u2.Theme.TextMuted.Color,
                                                Size = UDim2.new(0, 0, 1, 0),
                                                AutomaticSize = Enum.AutomaticSize.X,
                                            },
                                            {
                                                React.createElement(
                                                    "UIPadding",
                                                    {PaddingRight = UDim.new(0, constants.DefaultPadding)}
                                                ),
                                            }
                                        ),
                                        CollapseIcon = React.createElement(
                                            ImageSetLabel,
                                            {
                                                LayoutOrder = 2,
                                                BackgroundTransparency = 1,
                                                BorderSizePixel = 0,
                                                AnchorPoint = Vector2.new(0.5, 0.5),
                                                Position = UDim2.fromScale(0.5, 0.5),
                                                Size = u62,
                                                Image = u48,
                                                ImageColor3 = u2.Theme.UIEmphasis.Color,
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                )
            v7.InvisibleExpandButton = React.createElement(
                "TextButton",
                {
                    Size = UDim2.new(1, 0, 0, if not u16 then 0 else if not u26 then 0 else u21 + constants.DefaultPadding * 2),
                    BackgroundTransparency = 1,
                    Text = "",
                    [React.Event.Activated] = u47_2,
                    ["ZIndex"] = 5,
                    ["BorderSizePixel"] = 0,
                    ["AutoButtonColor"] = false,
                }
            )

            if u21 == 0 or not u16 or not (#a1.notifications > 1) then
                v2 = nil
            else
                v2 = React.createElement(
                    "Frame",
                    {
                        ZIndex = 10,
                        BackgroundTransparency = 0,
                        Size = UDim2.new(0, 125, 0, u58),
                        AutomaticSize = Enum.AutomaticSize.X,
                        Position = UDim2.new(0.5, 0, 1, 0),
                        AnchorPoint = Vector2.new(0.5, 1),
                        BackgroundColor3 = u2.Theme.BackgroundContrast.Color,
                    },
                    {
                        UICorner = React.createElement(
                            "UICorner",
                            {CornerRadius = u56}
                        ),
                        NumberedMoreTextAndIconFrame = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                BackgroundTransparency = 1,
                                AutomaticSize = Enum.AutomaticSize.XY,
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                            },
                            {
                                UIListLayout = React.createElement(
                                    "UIListLayout",
                                    {
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    }
                                ),
                                NumberMoreText = React.createElement(
                                    "TextLabel",
                                    {
                                        LayoutOrder = 1,
                                        BackgroundTransparency = 1,
                                        Text = u41
                                            and u41.moreText
                                                and string.gsub(u41.moreText, "{notificationCount}", (tostring(#a1.notifications - 1))),
                                        FontFace = u9,
                                        TextSize = FontSize,
                                        TextColor3 = u2.Theme.TextMuted.Color,
                                        Size = UDim2.new(0, 0, 1, 0),
                                        AutomaticSize = Enum.AutomaticSize.X,
                                    },
                                    {
                                        React.createElement(
                                            "UIPadding",
                                            {
                                                PaddingRight = UDim.new(0, constants.DefaultPadding),
                                            }
                                        ),
                                    }
                                ),
                                ExpandIcon = React.createElement(
                                    ImageSetLabel,
                                    {
                                        LayoutOrder = 2,
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        Size = u62,
                                        Image = u47,
                                        ImageColor3 = u2.Theme.UIEmphasis.Color,
                                    }
                                ),
                            }
                        ),
                    }
                )
            end

            v7.NumberMoreButton = v2
            v7.ListOfNotifications = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                v5
            )

            return createElement_9("Frame", v6, v7)
        end,
        {
            a1.notifications,
            u16,
            u21,
            u26,
            a1.impressionsTag,
            a1.impressionMetadataByNotificationId,
            u9,
            FontSize,
        }
    ))
end