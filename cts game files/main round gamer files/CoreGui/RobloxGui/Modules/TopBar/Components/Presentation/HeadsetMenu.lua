-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.HeadsetMenu
-- Decompile time: 4.51 ms

local CorePackages = game:GetService("CorePackages")
game:GetService("CoreGui")

local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Signals = require(CorePackages.Packages.Signals)
local Display = require(CorePackages.Workspace.Packages.Display)
local Parent = script.Parent.Parent.Parent
local EventConnection = require(Parent.Parent.Common.EventConnection)
local isSubjectToDesktopPolicies = require(CorePackages.Workspace.Packages.SharedFlags).isSubjectToDesktopPolicies
local FFlagTopBarSignalizeScreenSize = require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeScreenSize
local DisconnectedDialog = require(script.DisconnectedDialog)
local v1 = Roact.PureComponent:extend("HeadsetMenu")
v1.validateProps = t.strictInterface({
    screenSize = if not FFlagTopBarSignalizeScreenSize then t.Vector2 else nil,
    vrService = t.optional(t.union(t.instanceOf("VRService"), t.table)),
    guiService = t.optional(t.union(t.instanceOf("GuiService"), t.table)),
})
v1.defaultProps = {vrService = VRService, guiService = GuiService}

function v1.init(a1)
    -- Line: 37
    -- upvalues: isSubjectToDesktopPolicies (val), RunService (val), FFlagTopBarSignalizeScreenSize (val), Display (val)
    -- upvalues: Signals (val)
    a1.state = {vrDeviceAvailable = false, shouldShowDisconnectDialog = false}

    function a1.restartApp() -- Line: 43; upvalues: a1 (val), isSubjectToDesktopPolicies (upval), RunService (upval)
        local NotificationTypeList = a1.props.guiService:GetNotificationTypeList()

        if not isSubjectToDesktopPolicies() then
            RunService.Heartbeat:Wait()
            game:Shutdown()
        elseif not game:GetEngineFeature("EnableLuaControlsRestartApp") then
            a1.props.guiService:BroadcastNotification("", NotificationTypeList.NATIVE_EXIT)
        else
            a1.props.guiService:BroadcastNotification("", NotificationTypeList.RESTART_APP)
        end

        a1:setState({shouldShowDisconnectDialog = false})
    end

    if FFlagTopBarSignalizeScreenSize then
        local getViewportSize = (Display.GetDisplayStore(false)).getViewportSize
        a1.disposeScreenSize = Signals.createEffect(function(a1_2)
            -- Line: 65
            -- upvalues: a1 (val), getViewportSize (val)
            a1:setState({screenSize = getViewportSize(a1_2)})
        end)
    end
end

function v1.render(a1)
    -- Line: 73
    -- upvalues: Roact (val), EventConnection (val), DisconnectedDialog (val), FFlagTopBarSignalizeScreenSize (val)
    local createFragment = Roact.createFragment
    local v1 = {}
    local createElement = Roact.createElement
    local v2 = {
        event = a1.props.vrService:GetPropertyChangedSignal("VRDeviceAvailable"),
        callback = function() -- Line: 77; upvalues: a1 (val)
            a1:setState({vrDeviceAvailable = a1.props.vrService.VRDeviceAvailable})
        end,
    }
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {visible = a1.state.shouldShowDisconnectDialog}
    local screenSize = if not FFlagTopBarSignalizeScreenSize then
        a1.props.screenSize
    else
        a1.state.screenSize
    v4.screenSize = screenSize
    v4.onConfirm = a1.restartApp
    v4.guiService = a1.props.guiService
    v3.HeadsetDisconnectedDialog = createElement_2(DisconnectedDialog, v4)
    v1.HeadsetConnection = createElement(EventConnection, v2, v3)

    return createFragment(v1)
end

function v1.didMount(a1) -- Line: 93
    a1:setState({vrDeviceAvailable = a1.props.vrService.VRDeviceAvailable})
end

function v1.willUnmount(a1) -- Line: 99; upvalues: FFlagTopBarSignalizeScreenSize (val)
    if FFlagTopBarSignalizeScreenSize then
        a1.disposeScreenSize()
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 105
    if a1.state.vrDeviceAvailable ~= a3.vrDeviceAvailable
        and not a1.state.vrDeviceAvailable then
        a1:setState({shouldShowDisconnectDialog = true})
    end
end

if not FFlagTopBarSignalizeScreenSize then
    v1 = RoactRodux.connect(function(a1) -- Line: 116
        return {screenSize = a1.displayOptions.screenSize}
    end)(v1)
end

return v1