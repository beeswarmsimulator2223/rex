-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.components.StreamNotificationsHeader
-- Decompile time: 48.46 ms

local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local constants = require(StreamNotifications.constants)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useStyle = UIBlox.Core.Style.useStyle
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local UserInputService = game:GetService("UserInputService")
local EventStream = require(StreamNotifications.analytics.analyticsService).EventStream
local NotificationHelper = require(Parent.NotificationsCommon).NotificationHelper
local analyticsConstants = require(StreamNotifications.analytics.analyticsConstants)
local StreamNotificationDropdownExperimentation = require(StreamNotifications.StreamNotificationDropdownExperimentation)
local StreamNotificationSettingsExperimentation = require(StreamNotifications.StreamNotificationSettingsExperimentation)
local StreamNotificationSettingsActivation = require(StreamNotifications.StreamNotificationSettingsActivation)
local SharedFlags = require(Parent.SharedFlags)
local FFlagStreamNotificationUXSettingsHeader = SharedFlags.FFlagStreamNotificationUXSettingsHeader
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow

local function getSettingsButtonSize(a1, a2) -- Line: 36; types: a1: number, a2: number
    return a1 - a2 * 2
end

return function(a1)
    -- Line: 40
    -- upvalues: useStyle (val), useTokens (val), normalizeFontFace (val), UserInputService (val), useLocalization (val)
    -- upvalues: constants (val), StreamNotificationDropdownExperimentation (val)
    -- upvalues: FFlagStreamNotificationUXSettingsHeader (val), useDispatch (val)
    -- upvalues: StreamNotificationSettingsExperimentation (val), StreamNotificationSettingsActivation (val)
    -- upvalues: React (val), FFlagLuaAppAddTestIdsForArrow (val), IconButton (val), IconSize (val)
    -- upvalues: NotificationHelper (val), EventStream (val), analyticsConstants (val)
    -- types: a1: table
    local v1
    local v2 = useStyle()
    local v3 = useTokens()
    local v4 = normalizeFontFace(v3.Typography.HeadingSmall.Font)
    local FontSize = v3.Typography.HeadingSmall.FontSize
    local Y = if not UserInputService.StatusBarSize then
        0
    else
        if not a1.isSmallScreen then 0 else UserInputService.StatusBarSize.Y
    local v5 = useLocalization({headerText = constants.Text.HeaderKey})
    local v6 = StreamNotificationDropdownExperimentation.getDropdownEnabled()
    local v7 = false

    local function v8() -- Line: 57
    end

    if FFlagStreamNotificationUXSettingsHeader then
        local v9 = useDispatch()
        v8 = StreamNotificationSettingsActivation.createOnSettingsActivated(StreamNotificationSettingsExperimentation.getSettingsGearEnabled(), v6, a1.displayStream, v9)
    end

    if v6 then
        local HeaderMinHeight = constants.Dropdown.HeaderMinHeight
        local v10 = HeaderMinHeight - constants.DefaultPadding * 2
        local createElement = React.createElement
        local v11 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, HeaderMinHeight),
        }
        v1 = {}
        local createElement_2 = React.createElement
        local v12 = {
            Text = v5 and v5.headerText,
            FontFace = v4,
            TextSize = FontSize,
            TextColor3 = v2.Theme.TextEmphasis.Color,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            Size = UDim2.new(1, -(if not v7 then 0 else v10), 1, 0),
            BackgroundTransparency = 1,
        }
        local v13 = if not FFlagLuaAppAddTestIdsForArrow then
            nil
        else
            "data-testid=--stream-notifications-header-title"
        v12[React.Tag] = v13
        v1.HeaderText = createElement_2("TextLabel", v12)
        v1.SettingsButton = if not FFlagStreamNotificationUXSettingsHeader or not v7 then
            nil
        else
            React.createElement(
                IconButton,
                {
                    anchorPoint = Vector2.new(1, 0.5),
                    iconSize = IconSize.Medium,
                    icon = constants.Modal.SettingsIcon,
                    position = UDim2.new(1, 0, 0.5, 0),
                    size = UDim2.fromOffset(v10, v10),
                    onActivated = v8,
                }
            )

        return createElement("Frame", v11, v1)
    end

    local createElement_4 = React.createElement
    local v14 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, constants.Modal.HeaderHeight + Y),
    }
    local v15 = {}
    local createElement_5 = React.createElement
    v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, constants.Modal.HeaderHeight),
        Position = UDim2.new(0, 0, 1, 0),
        AnchorPoint = Vector2.new(0, 1),
    }
    local v16 = {}
    local createElement_6 = React.createElement
    local v17 = {layoutOrder = 1, anchorPoint = Vector2.new(0, 0), iconSize = IconSize.Medium}
    local BackIcon = if not a1.isSmallScreen then
        constants.Modal.CloseIcon
    else
        constants.Modal.BackIcon
    v17.icon = BackIcon
    v17.size = UDim2.new(0, constants.Modal.HeaderHeight - constants.Modal.Padding * 2, 0, constants.Modal.HeaderHeight - constants.Modal.Padding * 2)
    v17.position = UDim2.fromOffset(constants.Modal.Padding, constants.Modal.Padding)

    function v17.onActivated()
        -- Line: 128
        -- upvalues: a1 (val), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
        a1.displayStream(false)

        NotificationHelper.fireEvent(
            EventStream,
            analyticsConstants.Context.click,
            analyticsConstants.EventNames.closeContent,
            {closeMethod = analyticsConstants.CloseMethod.closeIcon}
        )
    end

    v16.CloseModal = createElement_6(IconButton, v17)
    local createElement_7 = React.createElement
    v17 = {
        Text = v5 and v5.headerText,
        FontFace = v4,
        TextSize = FontSize,
        TextColor3 = v2.Theme.TextEmphasis.Color,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 0, 0, constants.Modal.HeaderHeight),
        BackgroundTransparency = 1,
    }
    local v18 = if not FFlagLuaAppAddTestIdsForArrow then
        nil
    else
        "data-testid=--stream-notifications-header-title"
    v17[React.Tag] = v18
    v16.HeaderText = createElement_7("TextLabel", v17)
    v16.SettingsButton = if not FFlagStreamNotificationUXSettingsHeader or not v7 then
        nil
    else
        React.createElement(
            IconButton,
            {
                anchorPoint = Vector2.new(1, 0),
                iconSize = IconSize.Medium,
                icon = constants.Modal.SettingsIcon,
                position = UDim2.new(1, -constants.Modal.Padding, 0, constants.Modal.Padding),
                size = UDim2.fromOffset(constants.Modal.HeaderHeight - constants.Modal.Padding * 2, constants.Modal.HeaderHeight - constants.Modal.Padding * 2),
                onActivated = v8,
            }
        )
    v15.HeaderFrame = createElement_5("Frame", v1, v16)

    return createElement_4("Frame", v14, v15)
end