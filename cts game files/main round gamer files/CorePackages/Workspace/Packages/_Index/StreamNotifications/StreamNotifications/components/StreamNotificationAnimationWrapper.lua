-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.StreamNotificationAnimationWrapper
-- Decompile time: 16.87 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local React = require(Parent.React)
local constants = require(StreamNotifications.constants)
local ReactOtter = require(Parent.ReactOtter)
local SharedFlags = require(Parent.SharedFlags)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local DarkTheme = UIBlox.App.Style.Themes.DarkTheme
local StreamNotificationDropdownExperimentation = require(StreamNotifications.StreamNotificationDropdownExperimentation)
local NotificationsCommon = require(Parent.NotificationsCommon)
local NotificationCard = NotificationsCommon.NotificationCard
local NotificationHelper = NotificationsCommon.NotificationHelper
local NotificationCardProvider = NotificationsCommon.NotificationCardProvider
local marshalStreamNotificationData = NotificationHelper.marshalStreamNotificationData
local useImpressionsTagger = (require(Parent.Impressions)).useImpressionsTagger
local FFlagStreamNotificationImpressionLogging = SharedFlags.FFlagStreamNotificationImpressionLogging
local u43 = {stiffness = 207, damping = 24, mass = 1}

return function(a1)
    -- Line: 51
    -- upvalues: useStyle (val), StreamNotificationDropdownExperimentation (val), marshalStreamNotificationData (val)
    -- upvalues: React (val), ReactOtter (val), u43 (val), constants (val)
    -- upvalues: FFlagStreamNotificationImpressionLogging (val), useImpressionsTagger (val), DarkTheme (val)
    -- upvalues: NotificationCardProvider (val), NotificationCard (val)
    -- types: a1: table
    local v1 = useStyle()
    local u5 = StreamNotificationDropdownExperimentation.getDropdownEnabled()
    local v2 = marshalStreamNotificationData(a1.notification)
    local v3 = React.useRef(nil)
    local u16, u17 = React.useState(0)
    local v4, u37 = ReactOtter.useAnimatedBinding(
        {
            dismissHeight = 1,
            transparency = 1,
            collapsedHeight = if not a1.collapsed then 1 else 0,
            collapsedWidth = if not a1.collapsed then 0 else 1,
        },
        function() -- Line: 63; upvalues: a1 (val)
            if a1.notification.dismiss then
                a1.finishDismissNotification(a1.notification.id)
            end
        end
    )
    local useEffect = React.useEffect
    local v5 = {a1.notification.dismiss, a1.collapsed}

    useEffect(
        function() -- Line: 70; upvalues: u37 (val), ReactOtter (upval), a1 (val), u43 (upval)
            u37({
                dismissHeight = ReactOtter.spring(if not a1.notification.dismiss then 1 else 0, u43),
                transparency = ReactOtter.spring(if not a1.notification.dismiss then 1 else 0, u43),
                collapsedHeight = ReactOtter.spring(if not a1.collapsed then 1 else 0, u43),
                collapsedWidth = ReactOtter.spring(if not a1.collapsed then 0 else 1, u43),
            })
        end,
        v5
    )

    local function v6(a1_2) -- Line: 79; upvalues: a1 (val); types: a1_2: userdata
        if a1.onHeightChange then
            a1.onHeightChange(a1.layoutOrder, a1_2.AbsoluteSize.Y)
        end
    end

    local function v7(a1_2)
        -- Line: 85
        -- upvalues: a1 (val), u5 (val), constants (upval), u17 (val)
        -- types: a1_2: userdata
        if a1.notification.dismiss ~= true then
            u17(a1_2.AbsoluteSize.Y + (if not u5 then constants.DefaultPadding else 0))
        end
    end

    local u56 = 0
    local u69 = 0

    if not u5 then
        u56 = constants.DefaultPadding * 2

        if a1.layoutOrder == 2 then
            u69 = constants.DefaultPadding * 2
        elseif a1.layoutOrder == 3 then
            u69 = constants.DefaultPadding * 4
        elseif 4 <= a1.layoutOrder then
            u69 = constants.DefaultPadding * 6
        end
    end

    if FFlagStreamNotificationImpressionLogging then
        useImpressionsTagger(v3, a1.impressionsTag, a1.impressionIndex)
    end

    local createElement = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        ref = v3,
        Size = v4:map(function(a1_2)
            -- Line: 114
            -- upvalues: a1 (val), u56 (ref), u69 (ref), u16 (val), u5 (val), constants (upval)
            -- types: a1_2: table
            if a1.layoutOrder == 1 and a1.collapsed then
                return UDim2.new(1, -(u56 + u69 * a1_2.collapsedWidth), 0, a1_2.collapsedHeight * a1_2.dismissHeight * u16 + (if not u5 then constants.DefaultPadding else 0))
            end

            return UDim2.new(1, -(u56 + u69 * a1_2.collapsedWidth), 0, a1_2.collapsedHeight * a1_2.dismissHeight * u16)
        end),
    }
    v8.ClipsDescendants = if a1.layoutOrder == 1 then false else not not a1.collapsed
    v8.LayoutOrder = a1.layoutOrder or 1
    v8.ZIndex = if not a1.layoutOrder then 1 else -a1.layoutOrder
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {
        Size = v4:map(function(a1) -- Line: 138; upvalues: u16 (val); types: a1: table
            return UDim2.new(1, 0, 0, a1.dismissHeight * u16)
        end),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        LayoutOrder = a1.layoutOrder,
        [React.Change.AbsoluteSize] = v6,
    }
    local v11 = {}
    local createElement_3 = React.createElement
    local v12 = {
        ZIndex = 2,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local Color = if v1.theme ~= DarkTheme then
        v1.Theme.BackgroundMuted.Color
    else
        v1.Theme.Overlay.Color
    v12.BackgroundColor3 = Color
    v12.BackgroundTransparency = v4:map(function(a1) -- Line: 152
        return a1.transparency
    end)
    v12.Position = UDim2.fromScale(0.5, 0)
    v12.AnchorPoint = Vector2.new(0.5, 0)
    v11.FadeFrame = createElement_3(
        "Frame",
        v12,
        {}
    )
    v11.InnerFrame = React.createElement(
        "Frame",
        {
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            ZIndex = 1,
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0),
            [React.Change.AbsoluteSize] = v7,
        },
        {
            React.createElement(
                NotificationCardProvider,
                {
                    isCompact = false,
                    notificationPayload = a1.notification,
                    state = v2.state,
                    readOnly = not not a1.collapsed,
                    handleActions = a1.handleActions,
                    openMetaActions = a1.openMetaActions,
                },
                {
                    NotificationCard = React.createElement(
                        NotificationCard,
                        {isHover = false, layoutOrder = a1.layoutOrder}
                    ),
                }
            ),
        }
    )
    v9.DismissFrame = createElement_2("Frame", v10, v11)

    return (createElement("Frame", v8, v9))
end