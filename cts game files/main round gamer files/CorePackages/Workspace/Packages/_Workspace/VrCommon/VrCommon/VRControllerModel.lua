-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.VRControllerModel
-- Decompile time: 8.45 ms

local VRService = game:GetService("VRService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VrCommon = script:FindFirstAncestor("VrCommon")
local ViveController = require(VrCommon.Controllers.ViveController)
local TouchController = require(VrCommon.Controllers.TouchController)
local RiftController = require(VrCommon.Controllers.RiftController)
local IndexController = require(VrCommon.Controllers.IndexController)
local VRUtil = require(VrCommon.VRUtil)
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players.Changed:wait()

    LocalPlayer = Players.LocalPlayer
end

local u47 = {}
u47.__index = u47

function u47.new(a1) -- Line: 23; upvalues: u47 (val), VRService (val)
    local v1 = setmetatable(
        {},
        u47
    )
    v1.userCFrame = a1
    v1.enabled = false
    v1.currentModel = nil
    v1.currentVRDeviceName = VRService.VRDeviceName
    v1.modelIsInWorkspace = false
    v1.onVRDeviceChangedConn = nil
    v1.onCurrentCameraChangedConn = nil
    v1.onUserCFrameEnabledChangedConn = nil
    v1.onInputBeganConn = nil
    v1.onInputChangedConn = nil
    v1.onInputEndedConn = nil
    v1.controllerModel = nil

    return v1
end

function u47:createControllerModel()
    -- Line: 45
    -- upvalues: VRUtil (val), ViveController (val), RiftController (val), IndexController (val), TouchController (val)
    local v1 = VRUtil.getCurrentControllerType()

    if v1 == "Vive" then
        self.controllerModel = ViveController.new(self.userCFrame)
        return
    end

    if v1 == "Rift" then
        self.controllerModel = RiftController.new(self.userCFrame)
        return
    end

    if v1 == "Index" then
        self.controllerModel = IndexController.new(self.userCFrame)
        return
    end

    if v1 == "Touch" then
        self.controllerModel = TouchController.new(self.userCFrame)
        return
    end

    self.controllerModel = RiftController.new(self.userCFrame)
end

function u47:setCurrentModel() -- Line: 62; upvalues: VRService (val)
    if self.currentModel then
        self:setModelInWorkspace(false)
    end

    if not self.controllerModel then
        self:createControllerModel()
    end

    self.currentModel = self.controllerModel

    if self.enabled then
        self:setModelInWorkspace((VRService:GetUserCFrameEnabled(self.userCFrame)))
    end
end

function u47:setModelInWorkspace(a2) -- Line: 79
    if not self.currentModel then
        return
    end

    if a2 ~= self.modelIsInWorkspace then
        self.modelIsInWorkspace = a2

        if self.currentModel.model then
            if self.modelIsInWorkspace then
                self.currentModel.model.Parent = workspace
                return
            end

            self.currentModel.model.Parent = nil

            return
        end

        self.currentModel:setInWorkspace(a2)
    end
end

function u47.setEnabled(a1, a2) -- Line: 98; upvalues: VRService (val), UserInputService (val)
    if a2 ~= a1.enabled then
        a1.enabled = a2

        if a1.enabled then
            a1:setCurrentModel()

            a1.onCurrentCameraChangedConn = (workspace:GetPropertyChangedSignal("CurrentCamera")):Connect(function()
                -- Line: 105
                -- upvalues: a1 (val), VRService (upval)
                a1:setModelInWorkspace((VRService:GetUserCFrameEnabled(a1.userCFrame)))
            end)
            a1.onUserCFrameEnabledChangedConn = VRService.UserCFrameEnabled:connect(function(a1_2, a2)
                -- Line: 109
                -- upvalues: a1 (val)
                if a1_2 == a1.userCFrame then
                    a1:setModelInWorkspace(a2)
                end
            end)
            a1.onInputBeganConn = UserInputService.InputBegan:connect(function(...) -- Line: 115; upvalues: a1 (val)
                a1:onInputBegan(...)
            end)
            a1.onInputChangedConn = UserInputService.InputChanged:connect(function(...)
                -- Line: 118
                -- upvalues: a1 (val)
                a1:onInputChanged(...)
            end)
            a1.onInputEndedConn = UserInputService.InputEnded:connect(function(...) -- Line: 121; upvalues: a1 (val)
                a1:onInputEnded(...)
            end)

            a1:setModelInWorkspace((VRService:GetUserCFrameEnabled(a1.userCFrame)))

            return
        end

        if a1.onVRDeviceChangedConn then
            a1.onVRDeviceChangedConn:disconnect()

            a1.onVRDeviceChangedConn = nil
        end

        if a1.onCurrentCameraChangedConn then
            a1.onCurrentCameraChangedConn:disconnect()

            a1.onCurrentCameraChangedConn = nil
        end

        if a1.onUserCFrameEnabledChangedConn then
            a1.onUserCFrameEnabledChangedConn:disconnect()

            a1.onUserCFrameEnabledChangedConn = nil
        end

        if a1.onInputBeganConn then
            a1.onInputBeganConn:disconnect()

            a1.onInputBeganConn = nil
        end

        if a1.onInputChangedConn then
            a1.onInputChangedConn:disconnect()

            a1.onInputChangedConn = nil
        end

        if a1.onInputEndedConn then
            a1.onInputEndedConn:disconnect()

            a1.onInputEndedConn = nil
        end

        if a1.currentModel then
            a1:setModelInWorkspace(false)
        end
    end
end

function u47.update(a1, a2) -- Line: 162; upvalues: VRUtil (val)
    if not a1.enabled then
        return
    end

    if a1.currentModel then
        a1.currentModel:setCFrameAndScale(VRUtil.GetUserCFrameWorldSpace(a1.userCFrame), workspace.CurrentCamera.HeadScale)
    end
end

function u47:onInputBegan(a2, a3) -- Line: 173
    if self.enabled and self.modelIsInWorkspace then
        if self.currentModel then
            self.currentModel:onInputBegan(a2)
        end
    end
end

function u47:onInputChanged(a2, a3) -- Line: 182
    if self.enabled and self.modelIsInWorkspace then
        if self.currentModel then
            self.currentModel:onInputChanged(a2)
        end
    end
end

function u47:onInputEnded(a2, a3) -- Line: 191
    if self.currentModel then
        self.currentModel:onInputEnded(a2)
    end
end

function u47.getButtonPosition(a1, a2) -- Line: 197
    if a1.currentModel and a1.currentModel.getButtonPart then
        local v1 = a1.currentModel:getButtonPart(a2)

        if v1 then
            return v1.Position
        end
    end
end

return u47