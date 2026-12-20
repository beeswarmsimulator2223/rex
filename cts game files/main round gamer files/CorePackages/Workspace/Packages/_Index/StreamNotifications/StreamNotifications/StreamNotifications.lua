-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamNotifications
-- Decompile time: 18.28 ms

local CoreGui = game:GetService("CoreGui")
local StreamNotifications = script:FindFirstAncestor("StreamNotifications")
local Parent = StreamNotifications.Parent
local CurrentCamera = workspace.CurrentCamera
local constants = require(StreamNotifications.constants)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceWrapper = FocusNavigationUtils.FocusNavigableSurfaceWrapper
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum

require(Parent.ReactFocusNavigation)

local InputHandlers = require(Parent.InputHandlers)
local components = StreamNotifications.components
local StreamNotificationsHeader = require(components.StreamNotificationsHeader)
local StreamNotificationsContent = require(components.StreamNotificationsContent)
local EventStream = require(StreamNotifications.analytics.analyticsService).EventStream
local NotificationHelper = require(Parent.NotificationsCommon).NotificationHelper
local analyticsConstants = require(StreamNotifications.analytics.analyticsConstants)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppSupportDeviceSafeInsets = SharedFlags.FFlagLuaAppSupportDeviceSafeInsets
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local StreamNotificationDropdownExperimentation = require(StreamNotifications.StreamNotificationDropdownExperimentation)

local function calculateDropdownHeight(a1) -- Line: 39; upvalues: constants (val); types: a1: number
    return (math.min(constants.Dropdown.MaxHeight, (math.max(a1 - constants.Dropdown.VerticalMargin, constants.Dropdown.MinHeight))))
end

return function(a1)
    -- Line: 46
    -- upvalues: useStyle (val), StreamNotificationDropdownExperimentation (val), React (val), CurrentCamera (val)
    -- upvalues: constants (val), InputHandlers (val), NotificationHelper (val), EventStream (val)
    -- upvalues: analyticsConstants (val), StreamNotificationsHeader (val), StreamNotificationsContent (val)
    -- upvalues: FocusNavigableSurfaceWrapper (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: FFlagLuaAppSupportDeviceSafeInsets (val), ReactRoblox (val), CoreGui (val)
    -- types: a1: table
    local v1
    local v2 = useStyle()
    local u5 = StreamNotificationDropdownExperimentation.getDropdownEnabled()
    local useState = React.useState

    if not u5 then
        v1 = 0
    else
        local Y = CurrentCamera.ViewportSize.Y
        v1 = math.min(constants.Dropdown.MaxHeight, (math.max(Y - constants.Dropdown.VerticalMargin, constants.Dropdown.MinHeight)))
    end

    local v3, u30 = useState(v1)
    local v4, u44 = React.useState(CurrentCamera.ViewportSize.X < constants.Modal.WidthLimit)
    local v5 = {u5}

    React.useEffect(
        function() -- Line: 59; upvalues: u5 (val), u30 (val), CurrentCamera (upval), constants (upval), u44 (val)
            if u5 then
                local v1 = u30
                local Y = CurrentCamera.ViewportSize.Y

                v1((math.min(constants.Dropdown.MaxHeight, (math.max(Y - constants.Dropdown.VerticalMargin, constants.Dropdown.MinHeight)))))
            end

            local u29 = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
                -- Line: 63
                -- upvalues: u5 (upval), u30 (upval), CurrentCamera (upval), constants (upval), u44 (upval)
                if u5 then
                    local v1 = u30
                    local Y = CurrentCamera.ViewportSize.Y

                    v1((math.min(constants.Dropdown.MaxHeight, (math.max(Y - constants.Dropdown.VerticalMargin, constants.Dropdown.MinHeight)))))
                end

                if CurrentCamera.ViewportSize.X < constants.Modal.WidthLimit then
                    u44(true)
                    return
                end

                u44(false)
            end)

            return function() -- Line: 73; upvalues: u29 (val)
                u29:Disconnect()
            end
        end,
        v5
    )

    local v6, u58 = React.useState(true)
    v5 = React.useCallback(function(a1) -- Line: 79; upvalues: u58 (val)
        u58(a1)
    end)
    local v7, v8 = React.useState(true)
    local v9 = React.useRef(nil)
    local useMemo = React.useMemo
    local v10 = {a1.displayStream}
    local v11 = useMemo(
        function()
            -- Line: 86
            -- upvalues: InputHandlers (upval), a1 (val), NotificationHelper (upval), EventStream (upval)
            -- upvalues: analyticsConstants (upval)
            return InputHandlers.onRelease(function(a1_2)
                -- Line: 87
                -- upvalues: a1 (upval), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
                a1.displayStream(false)

                NotificationHelper.fireEvent(
                    EventStream,
                    analyticsConstants.Context.click,
                    analyticsConstants.EventNames.closeContent,
                    {closeMethod = analyticsConstants.CloseMethod.focusNavigationBack}
                )

                a1_2:cancel()
            end)
        end,
        v10
    )

    if u5 then
        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ClipsDescendants = true,
                Size = UDim2.new(0, constants.Dropdown.Width, 0, v3),
            },
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, constants.Dropdown.PaddingTop),
                        PaddingBottom = UDim.new(0, constants.Dropdown.PaddingBottom),
                        PaddingLeft = UDim.new(0, constants.Dropdown.HorizontalPadding),
                        PaddingRight = UDim.new(0, constants.Dropdown.HorizontalPadding - constants.Dropdown.ScrollBarThickness),
                    }
                ),
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDim.new(0, constants.Dropdown.HeaderBodyGap),
                    }
                ),
                Header = React.createElement(
                    StreamNotificationsHeader,
                    {isSmallScreen = false, displayStream = a1.displayStream}
                ),
                StreamNotificationsContent = React.createElement(
                    StreamNotificationsContent,
                    {
                        isSmallScreen = false,
                        showOverlay = function() -- Line: 129
                        end,
                        displayStream = a1.displayStream,
                        setDisplayScreenGuiEnabled = function() -- Line: 132
                        end,
                        dropdownHeight = v3,
                    }
                ),
            }
        )
    end

    local v12 = {}
    local createElement_6 = React.createElement
    local v13 = {
        ref = v9,
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = if not v6 then 1 else v2.Theme.Overlay.Transparency,
        BackgroundColor3 = v2.Theme.Overlay.Color,
        AutoButtonColor = false,
        BorderSizePixel = 0,
        Text = "",
    }

    v13[React.Event.Activated] = function()
        -- Line: 150
        -- upvalues: a1 (val), NotificationHelper (upval), EventStream (upval), analyticsConstants (upval)
        a1.displayStream(false)

        NotificationHelper.fireEvent(
            EventStream,
            analyticsConstants.Context.click,
            analyticsConstants.EventNames.closeContent,
            {closeMethod = analyticsConstants.CloseMethod.backgroundOverlay}
        )
    end

    local v14 = {}
    local createElement_7 = React.createElement
    local v15 = {AutoButtonColor = false, BorderSizePixel = 0, Text = "", Selectable = false}
    local v16 = if not v4 then
        UDim2.new(0, constants.Modal.Width, 0, constants.Modal.Height)
    else
        UDim2.new(1, 0, 1, 0)
    v15.Size = v16
    v15.Position = UDim2.new(0.5, 0, 0.5, 0)
    v15.AnchorPoint = Vector2.new(0.5, 0.5)
    v15.BackgroundColor3 = v2.Theme.BackgroundDefault.Color
    v15.BackgroundTransparency = v2.Theme.BackgroundDefault.Transparency
    v16 = {}
    local createElement_8 = React.createElement
    local v17 = {}
    local v18 = if v4 then
        UDim.new(0, 0)
    else
        UDim.new(0, constants.Modal.CornerRadius)
    v17.CornerRadius = v18
    v16.UICorner = createElement_8("UICorner", v17)
    v16.Header = React.createElement(
        StreamNotificationsHeader,
        {isSmallScreen = v4, displayStream = a1.displayStream}
    )
    v16.StreamNotificationsContent = React.createElement(
        StreamNotificationsContent,
        {
            showOverlay = v5,
            isSmallScreen = v4,
            displayStream = a1.displayStream,
            setDisplayScreenGuiEnabled = v8,
        }
    )
    v14.StreamNotificationsFrame = createElement_7("TextButton", v15, v16)
    v12.TextButtonOverlayBackground = createElement_6("TextButton", v13, v14)
    v10 = React.createElement(
        FocusNavigableSurfaceWrapper,
        {
            isIsolated = true,
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            frameProps = {ref = v9},
            customEventHandlers = {[FocusNavigationEventNameEnum.NavigateBack] = {handler = v11}},
        },
        v12
    )
    local displayOrder = if not FFlagKeepSideSheetOpenBesideMenu then
        10
    else
        if a1.displayOrder == nil then 10 else a1.displayOrder
    local None = if not FFlagLuaAppSupportDeviceSafeInsets then nil else Enum.ScreenInsets.None

    if FFlagKeepSideSheetOpenBesideMenu then
        return ReactRoblox.createPortal(
            {
                ScreenGui = React.createElement(
                    "ScreenGui",
                    {
                        IgnoreGuiInset = true,
                        Enabled = v7,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        DisplayOrder = displayOrder,
                        ScreenInsets = None,
                    },
                    {Surface = v10}
                ),
            },
            CoreGui
        )
    end

    return ReactRoblox.createPortal(
        {
            ScreenGui = React.createElement(
                "ScreenGui",
                {
                    IgnoreGuiInset = true,
                    Enabled = v7,
                    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                    DisplayOrder = displayOrder,
                    ScreenInsets = None,
                },
                {v10}
            ),
        },
        CoreGui
    )
end