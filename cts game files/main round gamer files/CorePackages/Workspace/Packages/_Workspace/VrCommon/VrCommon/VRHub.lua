-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.VRHub
-- Decompile time: 11.69 ms

local Parent = script:FindFirstAncestor("VrCommon").Parent
local StarterGui = game:GetService("StarterGui")
local VRService = game:GetService("VRService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local Create = require(Parent.AppCommonLib).Create
local LaserPointer = require(script.Parent.LaserPointer)
local VRControllerModel = require(script.Parent.VRControllerModel)
local SplashScreenManager = require(Parent.SplashScreenManager).SplashScreenManager
local SafetyBubble = require(script.Parent.SafetyBubble)
local u59 = {}
local u60 = {}
local u61 = {}
local u65 = HttpService:GenerateGUID(true)
u59.LaserPointer = nil
u59.ControllerModelsEnabled = false
u59.LeftControllerModel = nil
u59.RightControllerModel = nil
u59.isFPSAtTarget = SplashScreenManager.isFPSAtTarget()
u59.SafetyBubble = nil
u59.IsFirstPerson = false

StarterGui:RegisterSetCore(
    "VRLaserPointerMode",
    function(a1) -- Line: 44; upvalues: u59 (val), LaserPointer (val)
        if not u59.LaserPointer then
            return
        end

        if a1 and tostring(a1) then
            u59.LaserPointer:setMode(LaserPointer.Mode[tostring(a1)] or LaserPointer.Mode.Disabled)
        end
    end
)

local function enableControllerModels(a1) -- Line: 54; upvalues: u59 (val), VRControllerModel (val)
    if a1 ~= u59.ControllerModelsEnabled then
        u59.ControllerModelsEnabled = a1

        if a1 then
            if not u59.LeftControllerModel then
                u59.LeftControllerModel = VRControllerModel.new(Enum.UserCFrame.LeftHand)
            end

            u59.LeftControllerModel:setEnabled(true)

            if not u59.RightControllerModel then
                u59.RightControllerModel = VRControllerModel.new(Enum.UserCFrame.RightHand)
            end

            u59.RightControllerModel:setEnabled(true)

            return
        end

        if u59.LeftControllerModel then
            u59.LeftControllerModel:setEnabled(false)
        end

        if u59.RightControllerModel then
            u59.RightControllerModel:setEnabled(false)
        end
    end
end

StarterGui:RegisterSetCore(
    "VREnableControllerModels",
    function(a1) -- Line: 83; upvalues: VRService (val)
        if a1 then
            VRService.ControllerModels = Enum.VRControllerModelMode.Transparent
            return
        end

        VRService.ControllerModels = Enum.VRControllerModelMode.Disabled
    end
)

;(VRService:GetPropertyChangedSignal("ControllerModels")):Connect(function()
    -- Line: 91
    -- upvalues: enableControllerModels (val), VRService (val)
    enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
end)

local u94 = tick()

local function onRenderSteppedLast() -- Line: 96; upvalues: u94 (ref), u59 (val)
    local v1 = tick()
    local v2 = v1 - u94
    u94 = v1

    if u59.LaserPointer then
        u59.LaserPointer:update(v2)
    end

    if u59.LeftControllerModel then
        u59.LeftControllerModel:update(v2)
    end

    if u59.RightControllerModel then
        u59.RightControllerModel:update(v2)
    end

    if u59.SafetyBubble then
        u59.SafetyBubble:update(v2)
    end
end

local function onCameraCFrameChanged() -- Line: 117; upvalues: u59 (val)
    if u59.LaserPointer then
        u59.LaserPointer:update(0)
    end

    if u59.LeftControllerModel then
        u59.LeftControllerModel:update(0)
    end

    if u59.RightControllerModel then
        u59.RightControllerModel:update(0)
    end
end

local u97 = nil

;(workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
    -- Line: 135
    -- upvalues: u97 (ref), onCameraCFrameChanged (val)
    if u97 then
        u97:disconnect()
    end

    if workspace.CurrentCamera then
        u97 = (workspace.CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(onCameraCFrameChanged)
    end
end)

if u97 then
    u97:disconnect()
end

if workspace.CurrentCamera then
    u97 = ((workspace.CurrentCamera:GetPropertyChangedSignal("CFrame")):Connect(onCameraCFrameChanged))
end

local function onVREnabledChanged()
    -- Line: 149
    -- upvalues: VRService (val), UserInputService (val), u59 (val), LaserPointer (val), enableControllerModels (val)
    -- upvalues: RunService (val), u65 (val), onRenderSteppedLast (val), SafetyBubble (val), ContextActionService (val)
    if not VRService.VREnabled then
        if u59.LaserPointer then
            u59.LaserPointer:setMode(LaserPointer.Mode.Disabled)
        end

        RunService:UnbindFromRenderStep(u65)

        return
    end

    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide

    if not u59.LaserPointer then
        u59.LaserPointer = LaserPointer.new()
    end

    if u59.LaserPointer then
        if not u59.isFPSAtTarget then
            u59.LaserPointer:setMode(LaserPointer.Mode.Disabled)
        else
            u59.LaserPointer:setMode(LaserPointer.Mode.Navigation)
        end
    end

    enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
    RunService:BindToRenderStep(u65, Enum.RenderPriority.Last.Value, onRenderSteppedLast)

    if u59.LaserPointer then
        u59.LaserPointer:setForcePointer(true)
    end

    UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.ForceHide
    u59.SafetyBubble = SafetyBubble.new()

    ContextActionService:BindCoreActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2)
end

local function onVRSessionStateChanged()
    -- Line: 188
    -- upvalues: VRService (val), u59 (val), LaserPointer (val), enableControllerModels (val)
    if VRService.VRSessionState == Enum.VRSessionState.Focused then
        if u59.LaserPointer and u59.LaserPointer.Mode.Disabled then
            u59.LaserPointer:setMode(LaserPointer.Mode.Navigation)
            enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)
        end

        if u59.ControllerModelsEnabled then
            return
        end

        enableControllerModels(VRService.ControllerModels == Enum.VRControllerModelMode.Transparent)

        return
    end

    if u59.LaserPointer and u59.LaserPointer.Mode.Navigation then
        u59.LaserPointer:setMode(LaserPointer.Mode.Disabled)
    end

    if u59.ControllerModelsEnabled and u59.ControllerModelsEnabled ~= false then
        u59.ControllerModelsEnabled = false

        if u59.LeftControllerModel then
            u59.LeftControllerModel:setEnabled(false)
        end

        if u59.RightControllerModel then
            u59.RightControllerModel:setEnabled(false)
        end
    end
end

onVREnabledChanged()

VRService.Changed:connect(function(a1) -- Line: 207; upvalues: onVREnabledChanged (val), onVRSessionStateChanged (val)
    if a1 == "VREnabled" then
        onVREnabledChanged()
        return
    end

    if a1 == "VRSessionState" then
        onVRSessionStateChanged()
    end
end)

function u59.RegisterModule(a1, a2) -- Line: 219; upvalues: u60 (val)
    u60[a2.ModuleName] = a2
end

function u59.GetModule(a1, a2) -- Line: 223; upvalues: u60 (val)
    return u60[a2]
end

function u59.IsModuleOpened(a1, a2) -- Line: 227; upvalues: u61 (val)
    return u61[a2] ~= nil
end

function u59.GetOpenedModules(a1) -- Line: 231; upvalues: u61 (val)
    local v1 = {}

    for k, v in pairs(u61) do
        table.insert(v1, v)
    end

    return v1
end

u59.ModuleOpened = Create("BindableEvent")({Name = "VRModuleOpened"})

function u59.FireModuleOpened(a1, a2) -- Line: 245; upvalues: u60 (val), u61 (val), u59 (val)
    if not u60[a2] then
        error("Tried to open module that is not registered: " .. a2)
    end

    if u61[a2] ~= u60[a2] then
        u61[a2] = u60[a2]
        u59.ModuleOpened:Fire(a2)
    end
end

u59.ModuleClosed = Create("BindableEvent")({Name = "VRModuleClosed"})

function u59.FireModuleClosed(a1, a2) -- Line: 260; upvalues: u60 (val), u61 (val), u59 (val)
    if not u60[a2] then
        error("Tried to close module that is not registered: " .. a2)
    end

    if u61[a2] ~= nil then
        u61[a2] = nil
        u59.ModuleClosed:Fire(a2)
    end
end

function u59.KeepVRTopbarOpen(a1) -- Line: 271; upvalues: u61 (val)
    for k, v in pairs(u61) do
        if v.KeepVRTopbarOpen then
            return true
        end
    end

    return false
end

u59.ShowHighlightedLeaveGameIcon = false
u59.ShowHighlightedLeaveGameIconToggled = Create("BindableEvent")({Name = "ShowHighlightedLeaveGameIconToggled"})

function u59.SetShowHighlightedLeaveGameIconToggled(a1, a2) -- Line: 286; upvalues: u59 (val)
    if u59.ShowHighlightedLeaveGameIcon ~= a2 then
        u59.ShowHighlightedLeaveGameIcon = a2
        u59.ShowHighlightedLeaveGameIconToggled:Fire()
    end
end

u59.ShowTopBar = true
u59.ShowMoreMenu = false
u59.ShowTopBarChanged = Create("BindableEvent")({Name = "ShowTopBarChanged"})
u59.ShowMoreMenuChanged = Create("BindableEvent")({Name = "ShowMoreMenuChanged"})

function u59.SetShowTopBar(a1, a2) -- Line: 304; upvalues: u59 (val)
    if u59.ShowTopBar ~= a2 then
        u59.ShowTopBar = a2
        u59.ShowTopBarChanged:Fire()
    end
end

function u59.SetShowMoreMenu(a1, a2) -- Line: 311; upvalues: u59 (val)
    if u59.ShowMoreMenu ~= a2 then
        u59.ShowMoreMenu = a2
        u59.ShowMoreMenuChanged:Fire()
    end
end

function u59.ToggleSafetyBubble(a1) -- Line: 318; upvalues: u59 (val)
    if u59.SafetyBubble then
        u59.SafetyBubble:ToggleEnabled()
    end
end

function u59.GetControllerModel(a1, a2) -- Line: 324; upvalues: u59 (val)
    if a2 == Enum.UserCFrame.LeftHand then
        return u59.LeftControllerModel
    end

    if a2 == Enum.UserCFrame.RightHand then
        return u59.RightControllerModel
    end

    return nil
end

function u59.GetControllerButtonPosition(a1, a2) -- Line: 334; upvalues: u59 (val)
    local LeftControllerModel = u59.LeftControllerModel
        and u59.LeftControllerModel:getButtonPosition(a2)
    local RightControllerModel = u59.RightControllerModel
        and u59.RightControllerModel:getButtonPosition(a2)

    return LeftControllerModel, RightControllerModel
end

SplashScreenManager.addStatusChangeListener(function(a1) -- Line: 341; upvalues: u59 (val), onVREnabledChanged (val)
    u59.isFPSAtTarget = a1
    onVREnabledChanged()
end)

return u59