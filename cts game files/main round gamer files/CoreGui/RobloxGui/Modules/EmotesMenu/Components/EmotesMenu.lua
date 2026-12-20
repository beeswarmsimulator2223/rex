-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.EmotesMenu
-- Decompile time: 8.96 ms

local ContextActionService = game:GetService("ContextActionService")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local VRService = game:GetService("VRService")
local CoreGui = game:GetService("CoreGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Actions = Parent.Actions
local Thunks = Parent.Thunks
local HideMenu = require(Actions.HideMenu)
local SetLayout = require(Actions.SetLayout)
local ShowError = require(Actions.ShowError)
local HideError = require(Actions.HideError)
local OpenMenu = require(Thunks.OpenMenu)
local EmotesWheel = require(Parent_2.EmotesWheel)
local ErrorMessage = require(Parent_2.ErrorMessage)
local Constants = require(Parent.Constants)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local LocalPlayer = Players.LocalPlayer
local u83 = nil
local v1 = Roact.PureComponent:extend("EmotesMenu")

function v1.init(a1) -- Line: 39
    a1.savedSelectedCoreObject = nil
    a1.savedSelectedObject = nil
end

function v1.displayVisitShopMessage(a1) -- Line: 44; upvalues: RobloxTranslator (val), Constants (val)
    a1.props.showError((RobloxTranslator:FormatByKeyForLocale(Constants.LocalizationKeys.VisitShopToGetEmotes, a1.props.locale)))

    delay(
        Constants.ErrorDisplayTimeSeconds,
        function() -- Line: 48; upvalues: a1 (val)
            a1.props.hideError()
        end
    )
end

function v1.bindActions(a1)
    -- Line: 53
    -- upvalues: GuiService (val), UserInputService (val), ContextActionService (val), Constants (val)
    local ToggleMenuAction = Constants.ToggleMenuAction
    local EmoteMenuOpenKey = Constants.EmoteMenuOpenKey

    ContextActionService:BindAction(
        ToggleMenuAction,
        function(a1_2, a2, a3) -- Line: 54; upvalues: GuiService (upval), UserInputService (upval), a1 (val)
            if GuiService.MenuIsOpen then
                return Enum.ContextActionResult.Pass
            end

            if not UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                and not UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                if a2 == Enum.UserInputState.Begin then
                    if not a1.props.displayOptions.menuVisible then
                        a1.props.openMenu()
                    else
                        a1.props.hideMenu()
                    end
                end

                return nil
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        EmoteMenuOpenKey
    )
end

function v1.unbindActions(a1) -- Line: 84; upvalues: ContextActionService (val), Constants (val)
    ContextActionService:UnbindAction(Constants.ToggleMenuAction)
end

function v1:saveSelectedObject() -- Line: 88; upvalues: GuiService (val)
    self.savedSelectedCoreObject = GuiService.SelectedCoreObject
    GuiService.SelectedCoreObject = nil
    self.savedSelectedObject = GuiService.SelectedObject
    GuiService.SelectedObject = nil
end

function v1:resetSelectedObject() -- Line: 95; upvalues: GuiService (val), CoreGui (val), u83 (ref), LocalPlayer (val)
    local v1

    if GuiService.SelectedCoreObject == nil then
        v1 = true

        if self.savedSelectedCoreObject ~= nil then
            v1 = self.savedSelectedCoreObject:IsDescendantOf(CoreGui)
        end

        if v1 then
            GuiService.SelectedCoreObject = self.savedSelectedCoreObject
        end
    end

    if GuiService.SelectedObject == nil then
        if u83 == nil then
            u83 = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        end

        if not u83 then
            v1 = false
        else
            v1 = true

            if self.savedSelectedObject ~= nil then
                v1 = self.savedSelectedObject:IsDescendantOf(u83)
            end
        end

        if v1 then
            GuiService.SelectedObject = self.savedSelectedObject
        end
    end
end

function v1:viewPortSizeChanged() -- Line: 119; upvalues: Constants (val), Workspace (val)
    if self.props.layout == Constants.Layout.TenFoot then
        return
    end

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local ViewportSize = CurrentCamera.ViewportSize

    if ViewportSize == Vector2.new(1, 1) then
        return
    end

    local Large = Constants.Layout.Large
    local v1 = ViewportSize.X < Constants.SmallScreenMaxSize.X
    local v2 = ViewportSize.Y < Constants.SmallScreenMaxSize.Y

    if v1 or v2 then
        Large = Constants.Layout.Small
    end

    self.props.setLayout(Large)
end

function v1:currentCameraChanged() -- Line: 147; upvalues: Workspace (val)
    if self.viewportSizeChangedConn then
        self.viewportSizeChangedConn:Disconnect()
    end

    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera then
        self.viewportSizeChangedConn = (CurrentCamera:GetPropertyChangedSignal("ViewportSize")):Connect(function()
            -- Line: 154
            -- upvalues: self (val)
            self:viewPortSizeChanged()
        end)
        self:viewPortSizeChanged()
    end
end

function v1.didMount(a1)
    -- Line: 161
    -- upvalues: Workspace (val), GuiService (val), VRService (val), UserInputService (val)
    a1.currentCameraChangedConn = (Workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
        -- Line: 162
        -- upvalues: a1 (val)
        a1:currentCameraChanged()
    end)
    a1:currentCameraChanged()

    a1.menuOpenedConn = GuiService.MenuOpened:Connect(function() -- Line: 167; upvalues: a1 (val), VRService (upval)
        if a1.props.displayOptions.menuVisible and not VRService.VREnabled then
            a1.props.hideMenu()
        end
    end)
    a1.inputOutsideMenuConn = UserInputService.InputBegan:Connect(function(a1_2, a2) -- Line: 173; upvalues: a1 (val)
        if a2 or not a1.props.displayOptions.menuVisible then
            return
        end

        local UserInputType = a1_2.UserInputType

        if UserInputType == Enum.UserInputType.MouseButton1
            or UserInputType == Enum.UserInputType.Touch then
            a1.props.hideMenu()
        end
    end)

    a1:bindActions()
end

function v1.willUnmount(a1) -- Line: 193
    a1.currentCameraChangedConn:Disconnect()
    a1.viewportSizeChangedConn:Disconnect()
    a1.menuOpenedConn:Disconnect()
    a1.inputOutsideMenuConn:Disconnect()

    a1.currentCameraChangedConn = nil
    a1.viewportSizeChangedConn = nil
    a1.menuOpenedConn = nil
    a1.inputOutsideMenuConn = nil

    a1:unbindActions()
end

function v1.didUpdate(a1, a2, a3) -- Line: 207
    if a1.props.displayOptions.menuVisible ~= a2.displayOptions.menuVisible then
        if a1.props.displayOptions.menuVisible then
            a1:saveSelectedObject()
            return
        end

        a1:resetSelectedObject()
    end
end

function v1.render(a1) -- Line: 217; upvalues: Constants (val), Roact (val), EmotesWheel (val), ErrorMessage (val)
    local v1 = Constants.Layouts[a1.props.layout]
    local guiInset = a1.props.displayOptions.guiInset

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoLocalize = false,
            Position = UDim2.new(0, 0, 0, -guiInset),
            Size = UDim2.new(1, 0, 1, guiInset),
            ZIndex = Constants.EmotesMenuZIndex,
        },
        {
            Main = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = Constants.ScreenAvailable,
                },
                {
                    AsspectRatioConstraint = Roact.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = 1}
                    ),
                    SizeConstraint = Roact.createElement(
                        "UISizeConstraint",
                        {MinSize = v1.EmotesWheelMinSize, MaxSize = v1.EmotesWheelMaxSize}
                    ),
                    EmotesWheel = Roact.createElement(EmotesWheel),
                }
            ),
            ErrorMessage = Roact.createElement(ErrorMessage),
        }
    )
end

return (RoactRodux.connect(
    function(a1) -- Line: 251
        return {
            displayOptions = a1.displayOptions,
            emotesInfo = a1.emotesPage.emotesInfo,
            layout = a1.layout,
            locale = a1.locale,
        }
    end,
    function(a1)
        -- Line: 260
        -- upvalues: OpenMenu (val), HideMenu (val), SetLayout (val), ShowError (val), HideError (val)
        return {
            openMenu = function() -- Line: 262; upvalues: a1 (val), OpenMenu (upval)
                return a1(OpenMenu())
            end,
            hideMenu = function() -- Line: 266; upvalues: a1 (val), HideMenu (upval)
                return a1(HideMenu())
            end,
            setLayout = function(a1_2) -- Line: 270; upvalues: a1 (val), SetLayout (upval)
                return a1(SetLayout(a1_2))
            end,
            showError = function(a1_2) -- Line: 274; upvalues: a1 (val), ShowError (upval)
                return a1(ShowError(a1_2))
            end,
            hideError = function() -- Line: 278; upvalues: a1 (val), HideError (upval)
                return a1(HideError())
            end,
        }
    end
)(v1))