-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SideNavigation
-- Decompile time: 8.71 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local RoactRodux = InGameMenuDependencies.RoactRodux
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Interactable = UIBlox.Core.Control.Interactable
local ControlState = UIBlox.Core.Control.Enum.ControlState
local Parent = script.Parent.Parent
local FocusHandler = require(Parent.Components.Connection.FocusHandler)
local ZonePortal = require(Parent.Components.ZonePortal)
local CloseMenu = require(Parent.Thunks.CloseMenu)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local Constants = require(Parent.Resources.Constants)
local Direction = require(Parent.Enums.Direction)
local CloseMenuButton = require(script.CloseMenuButton)
local HomeButton = require(script.HomeButton)
local SystemMenuButton = require(script.SystemMenuButton)
local InGameMenuPolicy = require(Parent.InGameMenuPolicy)
local GetFFlagIGMGamepadSelectionHistory = require(Parent.Flags.GetFFlagIGMGamepadSelectionHistory)
local v1 = Roact.PureComponent:extend("SideNavigation")
local strictInterface = t.strictInterface
local v2 = {
    open = t.boolean,
    closeMenu = t.callback,
    goToHomePage = t.callback,
    goToSystemMenu = t.callback,
    currentPage = t.string,
    canCaptureFocus = t.optional(t.boolean),
}
v2.currentZone = GetFFlagIGMGamepadSelectionHistory() and t.optional(t.number) or nil
v2.enableInGameHomeIcon = t.optional(t.boolean)
v1.validateProps = strictInterface(v2)

function v1.init(a1) -- Line: 51; upvalues: ControlState (val), Constants (val), Roact (val), GuiService (val)
    function a1.controlStateUpdated(a1_2, a2) -- Line: 52; upvalues: ControlState (upval), a1 (val), Constants (upval)
        if a1_2 == ControlState.Hover
            and a2 ~= ControlState.Hover
            and a1.props.currentPage == Constants.InitalPageKey then
            a1.props.closeMenu()
        end
    end

    a1.firstItemRef = Roact.createRef()

    function a1.onContainerRendered(a1) -- Line: 62; upvalues: GuiService (upval)
        if a1 then
            GuiService:RemoveSelectionGroup("SideNavigation_IGMSelectionGroup")
            GuiService:AddSelectionParent("SideNavigation_IGMSelectionGroup", a1)
        end
    end
end

function v1:oldRender()
    -- Line: 71
    -- upvalues: GetFFlagIGMGamepadSelectionHistory (val), withFoundationOrUIBloxStyle (val), Roact (val)
    -- upvalues: CloseMenuButton (val), FocusHandler (val), GuiService (val), Constants (val), ZonePortal (val)
    -- upvalues: Direction (val)
    local u11 = nil

    if GetFFlagIGMGamepadSelectionHistory() then
        local v1 = true

        if self.props.currentZone == 0 then
            v1 = not self.props.open
        end

        u11 = v1
    end

    return (withFoundationOrUIBloxStyle(
        function(a1) -- Line: 77
            return {
                Theme = {
                    BackgroundUIContrast = {
                        Color = a1.Color.OverMedia.OverMedia_0.Color3,
                        Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                    },
                },
            }
        end,
        function(a1)
            -- Line: 83
            -- upvalues: Roact (upval), self (val), CloseMenuButton (upval), FocusHandler (upval), u11 (ref)
            -- upvalues: GetFFlagIGMGamepadSelectionHistory (upval), GuiService (upval), Constants (upval)
            -- upvalues: ZonePortal (upval), Direction (upval)
            local createElement = Roact.createElement
            local v1 = {
                AutoButtonColor = false,
                Text = "",
                BackgroundColor3 = a1.Theme.BackgroundUIContrast.Color,
                BackgroundTransparency = a1.Theme.BackgroundUIContrast.Transparency,
                BorderSizePixel = 0,
                Size = UDim2.new(0, 64, 1, 0),
                Visible = self.props.open,
                Selectable = false,
            }
            v1[Roact.Ref] = self.onContainerRendered
            local v2 = {
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingTop = UDim.new(0, 1)}
                ),
            }
            local createElement_3 = Roact.createElement
            local v3 = CloseMenuButton
            local v4 = {
                onActivated = self.props.closeMenu,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 4),
            }
            v4[Roact.Ref] = self.firstItemRef
            v2.CloseMenuButton = createElement_3(v3, v4)
            local createElement_4 = Roact.createElement
            v4 = {isFocused = self.props.canCaptureFocus, shouldForgetPreviousSelection = u11}
            v4.didFocus = GetFFlagIGMGamepadSelectionHistory()
                and function(a1) -- Line: 108; upvalues: GuiService (upval), self (upval)
                    GuiService.SelectedCoreObject = a1 or self.firstItemRef:getValue()
                end
                or function() -- Line: 110; upvalues: GuiService (upval), self (upval)
                    GuiService.SelectedCoreObject = self.firstItemRef:getValue()
                end
            v2.FocusHandler = createElement_4(FocusHandler, v4)
            local v5 = self.props.currentPage ~= Constants.InitalPageKey
                and Roact.createElement(
                    ZonePortal,
                    {targetZone = 1, direction = Direction.Right}
                )
                or nil
            v2.ZonePortal = v5

            return createElement("TextButton", v1, v2)
        end
    ))
end

function v1:newRender()
    -- Line: 122
    -- upvalues: Roact (val), SystemMenuButton (val), Constants (val), HomeButton (val), ZonePortal (val)
    -- upvalues: Direction (val), withFoundationOrUIBloxStyle (val), Interactable (val)
    local currentPage = self.props.currentPage
    local v1 = {
        Padding = Roact.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 4)}
        ),
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 4),
            }
        ),
        SystemMenuButton = Roact.createElement(
            SystemMenuButton,
            {
                layoutOrder = 1,
                on = currentPage == Constants.MainPagePageKey,
                onClose = self.props.closeMenu,
                onActivated = self.props.goToSystemMenu,
                anchorPoint = Vector2.new(0.5, 0),
                position = UDim2.new(0.5, 0, 0, 4),
                canCaptureFocus = self.props.canCaptureFocus,
            }
        ),
        HomeButton = Roact.createElement(
            HomeButton,
            {
                layoutOrder = 2,
                on = currentPage == Constants.LeaveToAppPromptPageKey,
                onActivated = self.props.goToHomePage,
                anchorPoint = Vector2.new(0.5, 0),
                position = UDim2.new(0.5, 0, 0, 8),
            }
        ),
    }
    local u84 = {}
    u84.Padding = Roact.createElement(
        "UIPadding",
        {PaddingTop = UDim.new(0, 1)}
    )
    u84.Content = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Selectable = false, Size = UDim2.fromScale(1, 1)},
        v1
    )
    local v2 = self.props.currentPage ~= Constants.InitalPageKey
        and Roact.createElement(
            ZonePortal,
            {targetZone = 1, direction = Direction.Right}
        )
        or nil
    u84.ZonePortal = v2

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 168
            return {
                Theme = {
                    BackgroundUIContrast = {
                        Color = a1.Color.OverMedia.OverMedia_0.Color3,
                        Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                    },
                },
            }
        end,
        function(a1) -- Line: 174; upvalues: Roact (upval), Interactable (upval), self (val), u84 (val)
            local createElement = Roact.createElement
            local v1 = Interactable
            local v2 = {
                onStateChanged = self.controlStateUpdated,
                AutoButtonColor = false,
                BackgroundColor3 = a1.Theme.BackgroundUIContrast.Color,
                BackgroundTransparency = a1.Theme.BackgroundUIContrast.Transparency,
                BorderSizePixel = 0,
                Size = UDim2.new(0, 64, 1, 0),
                Visible = self.props.open,
                Selectable = false,
            }
            v2[Roact.Ref] = self.onContainerRendered

            return createElement(v1, v2, u84)
        end
    )
end

function v1.render(a1) -- Line: 190
    if a1.props.enableInGameHomeIcon then
        return a1:newRender()
    end

    return a1:oldRender()
end

v1 = InGameMenuPolicy.connect(function(a1, a2) -- Line: 197
    return {enableInGameHomeIcon = a1.enableInGameHomeIcon()}
end)(v1)

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 203; upvalues: Constants (val), GetFFlagIGMGamepadSelectionHistory (val)
        local isMenuOpen = a1.isMenuOpen

        if isMenuOpen then
            isMenuOpen = not a1.respawn.dialogOpen

            if isMenuOpen then
                isMenuOpen = false

                if a1.displayOptions.inputType == Constants.InputType.Gamepad then
                    isMenuOpen = a1.currentZone == 0
                end
            end
        end

        local currentZone = nil

        if GetFFlagIGMGamepadSelectionHistory() then
            currentZone = a1.currentZone
        end

        return {
            canCaptureFocus = isMenuOpen,
            currentPage = a1.menuPage,
            open = a1.isMenuOpen,
            currentZone = currentZone,
        }
    end,
    function(a1) -- Line: 220; upvalues: CloseMenu (val), SetCurrentPage (val), Constants (val)
        return {
            closeMenu = function() -- Line: 222; upvalues: a1 (val), CloseMenu (upval)
                a1(CloseMenu)
            end,
            goToSystemMenu = function() -- Line: 225; upvalues: a1 (val), SetCurrentPage (upval), Constants (upval)
                a1(SetCurrentPage(Constants.MainPagePageKey))
            end,
            goToHomePage = function() -- Line: 228; upvalues: a1 (val), SetCurrentPage (upval), Constants (upval)
                a1(SetCurrentPage(Constants.LeaveToAppPromptPageKey))
            end,
        }
    end
)(v1)