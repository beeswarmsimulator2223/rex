-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.SubMenu
-- Decompile time: 26.70 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagEnableMenuTrailingBadge = SharedFlags.FFlagEnableMenuTrailingBadge
local FFlagAllowGrayUnsupportedFeatures = SharedFlags.FFlagAllowGrayUnsupportedFeatures
local u39 = game:DefineFastFlag("AvatarSwitcherHamburgerExposure", false)
local u45 = game:DefineFastString("AvatarSwitcherIXPLayer", "UIEcosystem.User.Migration")
local FFlagUnibarMenuOpenSubmenu = require(script.Parent.Parent.Parent.Flags).FFlagUnibarMenuOpenSubmenu
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local GamepadUtils = if not FFlagEnableConsoleExpControls then
    nil
else
    require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local VerticalScrollView = UIBlox.App.Container.VerticalScrollView
local ScrollBarType = UIBlox.App.Container.Enum.ScrollBarType
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local Foundation = require(CorePackages.Packages.Foundation)
local useCursor = Foundation.Hooks.useCursor
local Service = require(ChromeShared.Service)
local Chrome = require(CorePackages.Workspace.Packages.Chrome)
local ViewportUtil = require(ChromeShared.Service.ViewportUtil)
local Constants = require(ChromeShared.Unibar.Constants)
local MenuIconContext = if not FFlagEnableConsoleExpControls then
    nil
else
    require(ChromeShared.Parent.Parent.TopBar.Components.MenuIconContext)
local SubMenuContext = require(ChromeShared.Unibar.SubMenuContext)
local MenuTrailingBadge = if not FFlagEnableMenuTrailingBadge then
    nil
else
    require(ChromeShared.Unibar.MenuTrailingBadge)
local UnibarStyle = Chrome.UnibarStyle
local UserInputService = game:GetService("UserInputService")
local useChromeMenuItems = require(ChromeShared.Hooks.useChromeMenuItems)
local useObservableValue = require(ChromeShared.Hooks.useObservableValue)
local useTopbarInsetHeight = require(ChromeShared.Hooks.useTopbarInsetHeight)
local useMappedObservableValue = require(ChromeShared.Hooks.useMappedObservableValue)
local u180 = game:DefineFastFlag("FixChromeIntegrationLayoutBug", false)
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local UIManager = nil

if isInExperienceUIVREnabled then
    UIManager = require(CorePackages.Workspace.Packages.VrSpatialUi).UIManager
end

local IconHost = require(ChromeShared.Unibar.ComponentHosts.IconHost)
local RoundedSlot = Foundation.Enums.CursorType.RoundedSlot
local u223 = Vector2.new(0, 0)
local u225 = {}

local function isOverDisabledRow(a1) -- Line: 80; upvalues: CoreGui (val), u225 (val); types: a1: userdata
    for i, j in CoreGui:GetGuiObjectsAtPosition(a1.X, a1.Y) do
        for k in u225 do
            if j ~= k and not j:IsDescendantOf(k) then
                continue
            end

            return true
        end
    end

    return false
end

local u231 = {}
local u232 = nil

function MenuRow(a1)
    -- Line: 103
    -- upvalues: useStyle (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: React (val), SubMenuContext (val), FFlagEnableConsoleExpControls (val), MenuIconContext (val)
    -- upvalues: ControlState (val), FFlagEnableMenuTrailingBadge (val), FFlagAllowGrayUnsupportedFeatures (val)
    -- upvalues: u225 (val), Service (val), GuiService (val), StyledTextLabel (val), IconHost (val)
    -- upvalues: MenuTrailingBadge (val), isInExperienceUIVREnabled (val), InExperienceUIVRIXP (val), UIManager (ref)
    -- upvalues: Interactable (val), useCursor (val), RoundedSlot (val), u180 (val)
    local ICON_SIZE, SUBMENU_PADDING_LEFT, SUBMENU_PADDING_RIGHT, SUBMENU_ROW_CORNER_RADIUS, SUBMENU_ROW_LABEL_FONT,
        SUBMENU_ROW_PADDING, SUB_MENU_ROW_HEIGHT, v1
    local Theme = useStyle().Theme
    local u5 = {Transparency = 1}
    u5.Color = Color3.new(0, 0, 0)

    if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        ICON_SIZE = Constants.ICON_SIZE
        SUB_MENU_ROW_HEIGHT = Constants.SUB_MENU_ROW_HEIGHT
        SUBMENU_PADDING_LEFT = Constants.SUBMENU_PADDING_LEFT
        SUBMENU_PADDING_RIGHT = Constants.SUBMENU_PADDING_RIGHT
        SUBMENU_ROW_LABEL_FONT = Constants.SUBMENU_ROW_LABEL_FONT
        SUBMENU_ROW_PADDING = Constants.SUBMENU_ROW_PADDING
        SUBMENU_ROW_CORNER_RADIUS = Constants.SUBMENU_ROW_CORNER_RADIUS
    else
        local v2 = UnibarStyle.use()
        ICON_SIZE = v2.ICON_SIZE
        SUB_MENU_ROW_HEIGHT = v2.SUB_MENU_ROW_HEIGHT
        SUBMENU_PADDING_LEFT = v2.SUBMENU_PADDING_LEFT
        SUBMENU_PADDING_RIGHT = v2.SUBMENU_PADDING_RIGHT
        SUBMENU_ROW_LABEL_FONT = v2.SUBMENU_ROW_LABEL_FONT
        SUBMENU_ROW_PADDING = v2.SUBMENU_ROW_PADDING
        SUBMENU_ROW_CORNER_RADIUS = v2.SUBMENU_ROW_CORNER_RADIUS
    end

    local v3 = React.useContext(SubMenuContext)
    local v4 = if not FFlagEnableConsoleExpControls then nil else React.useContext(MenuIconContext)
    local v5, u60 = React.useBinding(u5)
    local v6 = React.useCallback(function(a1, a2)
        -- Line: 142
        -- upvalues: ControlState (upval), u60 (val), Theme (val), u5 (val)
        if a2 == ControlState.Pressed then
            u60(Theme.BackgroundOnPress)
            return
        end

        if a2 == ControlState.Hover then
            u60(Theme.BackgroundOnHover)
            return
        end

        u60(u5)
    end)
    local menuTrailingBadgeConfig = if not FFlagEnableMenuTrailingBadge then
        nil
    else
        a1.integration.menuTrailingBadgeConfig
    local u78 = FFlagAllowGrayUnsupportedFeatures

    if u78 then
        u78 = a1.integration.isDisabled == true
    end

    local u84 = if not FFlagAllowGrayUnsupportedFeatures then nil else React.useRef(nil)

    if FFlagAllowGrayUnsupportedFeatures then
        v1 = {u78}
        React.useEffect(
            function() -- Line: 157; upvalues: u84 (val), u78 (val), u225 (upval)
                local current = if not u84 then nil else u84.current

                if u78 and current then
                    u225[current] = true
                    return function() -- Line: 163; upvalues: u225 (upval), current (val)
                        u225[current] = nil
                    end
                end

                return nil
            end,
            v1
        )
    end

    local v7 = if not FFlagAllowGrayUnsupportedFeatures then
        {a1.id}
    else
        {a1.id, a1.activated, a1.integration, u78}
    local v8 = React.useCallback(
        function()
            -- Line: 172
            -- upvalues: FFlagAllowGrayUnsupportedFeatures (upval), u78 (val), a1 (val)
            -- upvalues: FFlagEnableConsoleExpControls (upval), Service (upval), GuiService (upval)
            if FFlagAllowGrayUnsupportedFeatures and u78 then
                if a1.integration.disabledActivated then
                    a1.integration.disabledActivated(a1.integration)
                end

                return
            end

            if not FFlagEnableConsoleExpControls then
                a1.activated()
                return
            end

            Service:disableFocusNav()

            GuiService.SelectedCoreObject = nil
            Service:setShortcutBar(nil)
            Service:selectedItem():set(nil)
            a1.activated()
        end,
        v7
    )
    local createElement = React.createElement
    local v9 = {lineHeight = 1, fluidSizing = true, richText = true}
    local v10 = if not FFlagEnableMenuTrailingBadge then
        UDim2.new(1, -ICON_SIZE - SUBMENU_PADDING_LEFT - SUBMENU_PADDING_RIGHT, 1, 0)
    else
        UDim2.fromScale(1, 1)
    v9.size = v10
    v9.fontStyle = SUBMENU_ROW_LABEL_FONT
    v9.colorStyle = if v3 then
        {
            Color = Theme.TextEmphasis.Color,
            Transparency = v3:map(function(a1)
                -- Line: 203
                -- upvalues: FFlagAllowGrayUnsupportedFeatures (upval), u78 (val)
                -- types: a1: number
                if FFlagAllowGrayUnsupportedFeatures and u78 then
                    return 1 - a1 * 0.5
                end

                return 1 - a1
            end),
        }
    else
        if not FFlagAllowGrayUnsupportedFeatures or not u78 then
            Theme.TextEmphasis
        else
            {
                Color = Theme.TextEmphasis.Color,
                Transparency = 1 - (1 - Theme.TextEmphasis.Transparency) * 0.5,
            }
    v9.text = a1.integration.label
    v9.textTruncate = Enum.TextTruncate.AtEnd
    v9.textXAlignment = Enum.TextXAlignment.Left
    v1 = createElement(StyledTextLabel, v9)
    local v11 = if not FFlagEnableMenuTrailingBadge then
        v1
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1)},
            {
                UIFlexItem = React.createElement(
                    "UIFlexItem",
                    {FlexMode = Enum.UIFlexMode.Fill}
                ),
                StyledTextLabel = v1,
            }
        )
    local createElement_4 = React.createElement
    local Fragment = React.Fragment
    local v12 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, SUBMENU_PADDING_LEFT),
                PaddingRight = UDim.new(0, SUBMENU_PADDING_RIGHT),
            }
        ),
    }
    v12.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, SUBMENU_ROW_PADDING),
        }
    )
    v12.IconHost = React.createElement(
        IconHost,
        {disableButtonBehaviors = true, integration = a1}
    )
    v12.Label = v11
    v12.TrailingBadge = if not FFlagEnableMenuTrailingBadge or not menuTrailingBadgeConfig then
        nil
    else
        React.createElement(
            MenuTrailingBadge,
            {integrationId = a1.integration.id, config = menuTrailingBadgeConfig}
        )
    v9 = createElement_4(Fragment, nil, v12)

    return React.createElement(
        Interactable,
        {
            Size = UDim2.new(1, 0, 0, SUB_MENU_ROW_HEIGHT * (if not isInExperienceUIVREnabled then 1 else if InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then 1 else UIManager.getInstance():getAdditionalCameraScaleIfNeeded())),
            BorderSizePixel = 0,
            BackgroundTransparency = v5:map(function(a1) -- Line: 274
                return a1.Transparency
            end),
            BackgroundColor3 = v5:map(function(a1) -- Line: 277
                return a1.Color
            end),
            SelectionImageObject = useCursor(RoundedSlot),
            [React.Event.Activated] = v8,
            ["ref"] = if not FFlagAllowGrayUnsupportedFeatures then nil else u84,
            ["LayoutOrder"] = a1.order,
            ["onStateChanged"] = v6,
            ["NextSelectionLeft"] = if not FFlagEnableConsoleExpControls then nil else v4.menuIconRef,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, SUBMENU_ROW_CORNER_RADIUS)}
            ),
            RowLabel = if not u180 then
                v9
            else
                React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        LayoutOrder = a1.order,
                    },
                    {RowContent = v9}
                ),
        }
    )
end

function isLeft(a1) -- Line: 304
    return a1 == Enum.HorizontalAlignment.Left
end

function SubMenu(a1)
    -- Line: 308
    -- upvalues: useStyle (val), React (val), useObservableValue (val), ViewportUtil (val), useTopbarInsetHeight (val)
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: GuiService (val), Service (val), FFlagEnableConsoleExpControls (val), UserInputService (val)
    -- upvalues: GamepadUtils (val), u39 (val), IXPServiceWrapper (val), u45 (val), isInExperienceUIVREnabled (val)
    -- upvalues: InExperienceUIVRIXP (val), UIManager (ref), isSpatial (val), UserGameSettings (val)
    -- upvalues: useMappedObservableValue (val), VerticalScrollView (val), ScrollBarType (val)
    -- types: a1: table
    local ICON_CELL_WIDTH, SUBMENU_BOTTOM_PADDING, SUBMENU_CORNER_RADIUS, SUB_MENU_ROW_HEIGHT, UNIBAR_END_PADDING,
        UNIBAR_LEFT_MARGIN, v1, v2
    local v3 = useStyle()
    local Theme = v3.Theme
    local u8 = React.useRef(nil)
    local v4 = useObservableValue(ViewportUtil.screenSize)
    local v5 = useTopbarInsetHeight()

    if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        UNIBAR_LEFT_MARGIN = Constants.UNIBAR_LEFT_MARGIN
        ICON_CELL_WIDTH = Constants.ICON_CELL_WIDTH
        UNIBAR_END_PADDING = Constants.UNIBAR_END_PADDING
        SUB_MENU_ROW_HEIGHT = Constants.SUB_MENU_ROW_HEIGHT
        SUBMENU_CORNER_RADIUS = Constants.SUBMENU_CORNER_RADIUS
        SUBMENU_BOTTOM_PADDING = Constants.SUBMENU_BOTTOM_PADDING
    else
        local v6 = UnibarStyle.use()
        UNIBAR_LEFT_MARGIN = v6.UNIBAR_LEFT_MARGIN
        ICON_CELL_WIDTH = v6.ICON_CELL_WIDTH
        UNIBAR_END_PADDING = v6.UNIBAR_END_PADDING
        SUB_MENU_ROW_HEIGHT = v6.SUB_MENU_ROW_HEIGHT
        SUBMENU_CORNER_RADIUS = v6.SUBMENU_CORNER_RADIUS
        SUBMENU_BOTTOM_PADDING = v6.SUBMENU_BOTTOM_PADDING
    end

    local v7 = SUB_MENU_ROW_HEIGHT * 0.5
    React.useEffect(
        function()
            -- Line: 338
            -- upvalues: u8 (val), GuiService (upval), Service (upval), FFlagEnableConsoleExpControls (upval)
            -- upvalues: UserInputService (upval), GamepadUtils (upval)
            local function moveLeft() -- Line: 339; upvalues: u8 (upval), GuiService (upval), Service (upval)
                local current = u8.current
                    and u8.current:IsAncestorOf(GuiService.SelectedCoreObject)

                if current then
                    Service:setSelectedByOffset(-1)
                end
            end

            local function moveRight() -- Line: 346; upvalues: u8 (upval), GuiService (upval), Service (upval)
                local current = u8.current
                    and u8.current:IsAncestorOf(GuiService.SelectedCoreObject)

                if current then
                    Service:setSelectedByOffset(1)
                end
            end

            local u10 = nil

            if FFlagEnableConsoleExpControls then
                u10 = UserInputService.InputChanged:Connect(function(a1)
                    -- Line: 357
                    -- upvalues: UserInputService (upval), GamepadUtils (upval), u8 (upval), GuiService (upval)
                    -- upvalues: Service (upval)
                    local X, current, current_3
                    local v1 = UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)
                    local v2 = nil
                    local v3 = nil

                    for i, j in v1, v2, v3 do
                        if j.KeyCode == Enum.KeyCode.Thumbstick1 then
                            X = GamepadUtils.normalizeStickByDeadzone(Vector2.new(j.Position.X, j.Position.Y)).X

                            if X < -0.5 then
                                current = u8.current
                                    and u8.current:IsAncestorOf(GuiService.SelectedCoreObject)

                                if current then
                                    Service:setSelectedByOffset(-1)
                                end
                            elseif X > 0.5 then
                                current_3 = u8.current
                                    and u8.current:IsAncestorOf(GuiService.SelectedCoreObject)

                                if current_3 then
                                    Service:setSelectedByOffset(1)
                                end
                            end
                        end
                    end
                end)
            end

            local u16 = UserInputService.InputBegan:Connect(function(a1)
                -- Line: 379
                -- upvalues: u8 (upval), GuiService (upval), Service (upval)
                local KeyCode = a1.KeyCode

                if KeyCode ~= Enum.KeyCode.Left and KeyCode ~= Enum.KeyCode.DPadLeft then
                    if KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.DPadRight then
                        local current = u8.current
                            and u8.current:IsAncestorOf(GuiService.SelectedCoreObject)

                        if current then
                            Service:setSelectedByOffset(1)
                        end
                    end

                    return
                end

                local current_3 = u8.current
                    and u8.current:IsAncestorOf(GuiService.SelectedCoreObject)

                if not current_3 then
                    return
                end

                Service:setSelectedByOffset(-1)
            end)

            return function() -- Line: 388; upvalues: FFlagEnableConsoleExpControls (upval), u10 (ref), u16 (val)
                if FFlagEnableConsoleExpControls then
                    u10:Disconnect()
                end

                u16:Disconnect()
            end
        end,
        {}
    )

    if u39 then
        React.useEffect(
            function() -- Line: 398; upvalues: IXPServiceWrapper (upval), u45 (upval)
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u45)
            end,
            {}
        )
    end

    local v8 = v5 + ICON_CELL_WIDTH
    local v9 = (if not a1 then
        0
    else
        if not a1.items then 0 else SUB_MENU_ROW_HEIGHT * #a1.items)
        * (if not isInExperienceUIVREnabled then
            1
        else
            if InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then
                1
            else
                UIManager.getInstance():getAdditionalCameraScaleIfNeeded())
    local Y = if not a1.panelSize then v9 else a1.panelSize.Y
    local v10 = isInExperienceUIVREnabled and isSpatial()
    local u128 = if not v10 then math.min(v4.Y - v8, v1) else math.min(v9, Y)

    if not v10 and v4.Y - v8 < v1 then
        v2 = math.floor((v4.Y - v8) / SUB_MENU_ROW_HEIGHT)
        u128 = if not (SUB_MENU_ROW_HEIGHT * v2 + v7 <= v4.Y - v8) then
            SUB_MENU_ROW_HEIGHT * v2 - v7
        else
            SUB_MENU_ROW_HEIGHT * v2 + v7
    end

    v2 = {}
    v2.UIListLayout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local createElement_2 = React.createElement
    local v11 = {}
    local v12 = if UserGameSettings.ReducedMotion or not a1.menuTransition then
        Vector2.new(0, u128)
    else
        a1.menuTransition:map(function(a1) -- Line: 435; upvalues: u128 (ref)
            return Vector2.new(0, u128 * a1)
        end)
    v11.MinSize = v12
    v2.UISizeConstraint = createElement_2("UISizeConstraint", v11)
    v2.BottomPadding = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 10000,
            Size = UDim2.new(0, 0, 0, SUBMENU_BOTTOM_PADDING),
        }
    )

    for i, j in a1.items do
        v2[j.id] = (React.createElement(MenuRow, j))
    end

    local v13 = useMappedObservableValue(Service:orderAlignment(), isLeft)
    local u254 = v3.Theme.BackgroundUIContrast.Transparency
        * v3.Settings.PreferredTransparency
    local zero = if not v10 then
        if not v13 then Vector2.new(1, 0) else Vector2.zero
    else
        Vector2.new(0, 1)
    local createElement_4 = React.createElement
    local v14 = {}
    local v15 = if not v10 then
        UDim2.new(0, ICON_CELL_WIDTH * 4 + UNIBAR_LEFT_MARGIN + UNIBAR_END_PADDING * 2, 0, 0)
    else
        UDim2.new(1, 0, 0, if not v10 then v9 else math.min(v9, Y))
    v14.Size = v15
    v14.AnchorPoint = zero
    v15 = if not v10 then
        UDim2.new(0, -v5 - 2 + UNIBAR_LEFT_MARGIN, 0, 0)
    else
        UDim2.new(0, 0, 1, 0)
    v14.Position = v15
    v14.BackgroundColor3 = Theme.BackgroundUIContrast.Color
    v15 = if not a1.menuTransition then
        u254
    else
        a1.menuTransition:map(function(a1) -- Line: 475; upvalues: u254 (val)
            return u254 + (1 - u254) * (1 - a1)
        end)
    v14.BackgroundTransparency = v15
    v14.AutomaticSize = if not v10 then Enum.AutomaticSize.Y else nil
    v14.ref = u8
    v14.SelectionGroup = if not FFlagEnableConsoleExpControls then nil else true
    v14.SelectionBehaviorDown = if not FFlagEnableConsoleExpControls then
        nil
    else
        Enum.SelectionBehavior.Stop

    return (createElement_4(
        "Frame",
        v14,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, SUBMENU_CORNER_RADIUS)}
            ),
            ScrollingFrame = React.createElement(
                VerticalScrollView,
                {
                    selectable = false,
                    size = UDim2.new(1, 0, 1, 0),
                    canvasSizeY = UDim.new(0, if not v10 then v1 else v9),
                    scrollBarType = ScrollBarType.Compact,
                },
                v2
            ),
        }
    ))
end

return function(a1)
    -- Line: 501
    -- upvalues: React (val), useObservableValue (val), Service (val), useChromeMenuItems (val), ReactOtter (val)
    -- upvalues: u231 (ref), u232 (ref), Constants (val), UserInputService (val), u223 (ref)
    -- upvalues: FFlagAllowGrayUnsupportedFeatures (val), isOverDisabledRow (val), isInExperienceUIVREnabled (val)
    -- upvalues: isSpatial (val), InExperienceUIVRIXP (val), FFlagUnibarMenuOpenSubmenu (val), SubMenuContext (val)
    -- types: a1: table
    local u24
    local v1 = {}
    local u5 = React.useRef(nil)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u19 = useObservableValue(Service:currentSubMenu())
    _, u24 = React.useState(0)
    local v2 = useChromeMenuItems()
    local children = {}
    local v3, u33 = ReactOtter.useAnimatedBinding(
        0,
        function(a1) -- Line: 514; upvalues: u24 (val)
            u24(a1)
        end
    )
    local v4 = {u19}

    React.useEffect(
        function()
            -- Line: 519
            -- upvalues: u231 (upval), children (ref), u232 (upval), u19 (val), u24 (val), u33 (val), ReactOtter (upval)
            -- upvalues: Constants (upval), u13 (val), UserInputService (upval), u223 (upval), u9 (val)
            -- upvalues: FFlagAllowGrayUnsupportedFeatures (upval), isOverDisabledRow (upval), Service (upval), u5 (val)
            -- upvalues: isInExperienceUIVREnabled (upval), isSpatial (upval), InExperienceUIVRIXP (upval)
            u231 = children
            u232 = u19

            if not u19 then
                u24(1)
                u33(ReactOtter.spring(0, Constants.MENU_ANIMATION_SPRING))
            else
                u24(0)
                u33(ReactOtter.spring(1, Constants.MENU_ANIMATION_SPRING))

                u13.current = UserInputService.TouchStarted:Connect(function(a1) -- Line: 527; upvalues: u223 (upval)
                    u223 = Vector2.new(a1.Position.X, a1.Position.Y)
                end)
                u9.current = UserInputService.TouchTap:Connect(function(a1)
                    -- Line: 531
                    -- upvalues: u223 (upval), FFlagAllowGrayUnsupportedFeatures (upval), isOverDisabledRow (upval)
                    -- upvalues: Service (upval)
                    if a1[1] - u223 ~= Vector2.zero then
                        return
                    end

                    if FFlagAllowGrayUnsupportedFeatures and isOverDisabledRow(a1[1]) then
                        return
                    end

                    local v1 = Service:currentSubMenu():get()

                    if v1 then
                        Service:toggleSubMenu(v1)
                    end
                end)
                u5.current = UserInputService.InputEnded:Connect(function(a1, a2)
                    -- Line: 546
                    -- upvalues: isInExperienceUIVREnabled (upval), isSpatial (upval), InExperienceUIVRIXP (upval)
                    -- upvalues: FFlagAllowGrayUnsupportedFeatures (upval), isOverDisabledRow (upval), Service (upval)
                    -- types: a1: userdata
                    if isInExperienceUIVREnabled
                        and isSpatial()
                        and not InExperienceUIVRIXP:isMovePanelToCenter() then
                        return
                    end

                    local v1 = a1.UserInputType == Enum.UserInputType.MouseButton1

                    if FFlagAllowGrayUnsupportedFeatures
                        and v1
                        and isOverDisabledRow(Vector2.new(a1.Position.X, a1.Position.Y)) then
                        return
                    end

                    local v2 = Service:currentSubMenu():get()

                    if v2 and v1 then
                        Service:toggleSubMenu(v2)
                    end
                end)
            end

            return function() -- Line: 575; upvalues: u5 (upval), u9 (upval), u13 (upval)
                if u5.current then
                    u5.current:Disconnect()

                    u5.current = nil
                end

                if u9.current then
                    u9.current:Disconnect()

                    u9.current = nil
                end

                if u13.current then
                    u13.current:Disconnect()

                    u13.current = nil
                end
            end
        end,
        v4
    )

    if u19 and v2 then
        for i, j in v2 do
            if u19 == j.id then
                children = j.children
                break
            end
        end
    end

    if not (#children > 0) then
        local v5 = #u231

        if v5 > 0 then
            v5 = u232
            v1[v5] = (React.createElement(
                SubMenu,
                {items = u231, menuTransition = v3, panelSize = a1.panelSize}
            ))
        end
    else
        v1[u19] = (React.createElement(
            SubMenu,
            {items = children, menuTransition = v3, panelSize = a1.panelSize}
        ))
    end

    local createElement_3 = React.createElement
    v4 = {Name = "SubMenuHost", BorderSizePixel = 0, BackgroundTransparency = 1}
    local v6 = if not isInExperienceUIVREnabled then
        UDim2.new(0, 0, 1, 0)
    else
        if not isSpatial() then UDim2.new(0, 0, 1, 0) else UDim2.new(1, 0, 1, 0)
    v4.Size = v6
    v4.ref = if not FFlagUnibarMenuOpenSubmenu then nil else a1.subMenuHostRef

    return (createElement_3(
        "Frame",
        v4,
        (React.createElement(
            SubMenuContext.Provider,
            {value = v3},
            v1
        ))
    ))
end