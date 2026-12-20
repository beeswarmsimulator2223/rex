-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.LayoutProvider
-- Decompile time: 3.42 ms

local CorePackages = game:GetService("CorePackages")
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local UserInputService = game:GetService("UserInputService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local ShareGame = Modules.Settings.Pages.ShareGame
local Constants = require(ShareGame.Constants)
local SetDeviceOrientation = require(CorePackages.Workspace.Packages.DeviceOrientationRodux).Actions.SetDeviceOrientation
local SetIsSmallTouchScreen = require(ShareGame.Actions.SetIsSmallTouchScreen)
local SetDeviceLayout = require(ShareGame.Actions.SetDeviceLayout)
local v1 = Roact.Component:extend("LayoutProvider")

function v1.didMount(a1) -- Line: 22
    if workspace.CurrentCamera then
        a1:setObservedCamera(workspace.CurrentCamera)
    end

    a1.cameraChangedListener = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
        -- Line: 27
        -- upvalues: a1 (val)
        if workspace.CurrentCamera then
            a1:setObservedCamera(workspace.CurrentCamera)
        end
    end)
end

function v1.willUnmount(a1) -- Line: 34
    if a1.cameraChangedListener then
        a1.cameraChangedListener:Disconnect()
    end

    if a1.viewportSizeListener then
        a1.viewportSizeListener:Disconnect()
    end
end

function v1:setObservedCamera(a2) -- Line: 44
    if self.viewportSizeListener then
        self.viewportSizeListener:Disconnect()
    end

    self:checkAllDeviceInfo(a2.ViewportSize)

    self.viewportSizeListener = (a2:GetPropertyChangedSignal("ViewportSize")):Connect(function()
        -- Line: 51
        -- upvalues: a2 (val), self (val)
        local ViewportSize = a2.ViewportSize

        if not (ViewportSize.X <= 1) and not (ViewportSize.Y <= 1) then
            self:checkAllDeviceInfo(ViewportSize)
        end
    end)
end

function v1:checkDeviceOrientation(a2) -- Line: 63; upvalues: Constants (val)
    local LANDSCAPE = a2.Y < a2.X and Constants.DeviceOrientation.LANDSCAPE
        or Constants.DeviceOrientation.PORTRAIT

    if self._deviceOrientation ~= LANDSCAPE then
        self._deviceOrientation = LANDSCAPE
        self.props.setDeviceOrientation(LANDSCAPE)
    end
end

function v1:checkDeviceIsSmallTouchScreen(a2) -- Line: 73; upvalues: UserInputService (val)
    local TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (a2.X < 700) then
            TouchEnabled = a2.Y < 500
        end
    end

    if self._isSmallTouchScreen ~= TouchEnabled then
        self._isSmallTouchScreen = TouchEnabled
        self.props.setIsSmallTouchScreen(self._isSmallTouchScreen)
    end
end

function v1:checkDeviceLayout() -- Line: 83; upvalues: Constants (val), UserInputService (val)
    local PHONE_LANDSCAPE = if not self._isSmallTouchScreen then
        if not UserInputService.TouchEnabled then
            Constants.DeviceLayout.DESKTOP
        else
            if self._deviceOrientation ~= Constants.DeviceOrientation.LANDSCAPE then
                Constants.DeviceLayout.TABLET_PORTRAIT
            else
                Constants.DeviceLayout.TABLET_LANDSCAPE
    else
        if self._deviceOrientation ~= Constants.DeviceOrientation.LANDSCAPE then
            Constants.DeviceLayout.PHONE_PORTRAIT
        else
            Constants.DeviceLayout.PHONE_LANDSCAPE

    if self._deviceLayout ~= PHONE_LANDSCAPE then
        self._deviceLayout = PHONE_LANDSCAPE
        self.props.setDeviceLayout(self._deviceLayout)
    end
end

function v1:checkAllDeviceInfo(a2) -- Line: 108
    self:checkDeviceOrientation(a2)
    self:checkDeviceIsSmallTouchScreen(a2)
    self:checkDeviceLayout()
end

function v1.render(a1) -- Line: 114; upvalues: Roact (val)
    return Roact.oneChild(a1.props[Roact.Children])
end

return RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1)
        -- Line: 118
        -- upvalues: SetDeviceOrientation (val), SetIsSmallTouchScreen (val), SetDeviceLayout (val)
        return {
            setDeviceOrientation = function(a1_2) -- Line: 120; upvalues: a1 (val), SetDeviceOrientation (upval)
                return a1(SetDeviceOrientation(a1_2))
            end,
            setIsSmallTouchScreen = function(a1_2) -- Line: 123; upvalues: a1 (val), SetIsSmallTouchScreen (upval)
                return a1(SetIsSmallTouchScreen(a1_2))
            end,
            setDeviceLayout = function(a1_2) -- Line: 126; upvalues: a1 (val), SetDeviceLayout (upval)
                return a1(SetDeviceLayout(a1_2))
            end,
        }
    end
)(v1)