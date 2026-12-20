-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRAvatarHeightScaling
-- Decompile time: 5.47 ms

local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Players = game:GetService("Players")
local AvatarUtil = require(CorePackages.Workspace.Packages.CoreScriptsCommon).AvatarUtil
local FFlagVRAvatarUseExtractedModules = require(script.Parent.Parent.Flags.FFlagVRAvatarUseExtractedModules)
local VRHeadScale = require(script.Parent.VRHeadScale)
local u39 = {}
u39.__index = u39

function u39.new() -- Line: 15; upvalues: u39 (val), AvatarUtil (val), VRService (val), UserGameSettings (val)
    local u3 = setmetatable(
        {},
        u39
    )
    u3.avatarUtil = AvatarUtil.new()

    ;(VRService:GetPropertyChangedSignal("AutomaticScaling")):Connect(function() -- Line: 19; upvalues: u3 (val)
        u3:onScalingChanged()
    end)

    ;(UserGameSettings:GetPropertyChangedSignal("PlayerHeight")):Connect(function() -- Line: 22; upvalues: u3 (val)
        u3:onPlayerHeightChanged()
    end)

    VRService.UserCFrameChanged:Connect(function(a1, a2) -- Line: 25; upvalues: u3 (val)
        if a1 == Enum.UserCFrame.Floor then
            u3:onPlayerHeightChanged()
        end
    end)

    u3:onScalingChanged()

    return u3
end

function u39:setHeadScale(a2)
    -- Line: 37
    -- upvalues: VRService (val), FFlagVRAvatarUseExtractedModules (val), VRHeadScale (val), UserGameSettings (val)
    if VRService.AutomaticScaling ~= Enum.VRScaling.World then
        return
    end

    local SubjectHeight = self:GetSubjectHeight(a2)

    if SubjectHeight and not (SubjectHeight <= 0) then
        local v1 = -VRService:GetUserCFrame(Enum.UserCFrame.Floor).Position.Y
        local v2 = if not FFlagVRAvatarUseExtractedModules then
            if not (v1 < 0.8 * UserGameSettings.PlayerHeight) then
                SubjectHeight / v1
            else
                SubjectHeight / UserGameSettings.PlayerHeight
        else
            VRHeadScale.computeHeadScale(SubjectHeight, v1, UserGameSettings.PlayerHeight)
        local CurrentCamera = workspace.CurrentCamera

        if not CurrentCamera then
            return
        end

        CurrentCamera.HeadScale = v2
    end
end

function u39.GetSubjectHeight(a1, a2) -- Line: 68; upvalues: FFlagVRAvatarUseExtractedModules (val), VRHeadScale (val)
    if FFlagVRAvatarUseExtractedModules then
        return VRHeadScale.getSubjectHeight(a2)
    end

    local Humanoid = a2:FindFirstChild("Humanoid")

    if Humanoid and (Humanoid:GetState()) == Enum.HumanoidStateType.Dead then
        return
    end

    local RootPart = Humanoid and Humanoid.RootPart or a2:FindFirstChild("HumanoidRootPart")

    if RootPart and Humanoid then
        local HipHeight = Humanoid.HipHeight

        if Humanoid.RigType == Enum.HumanoidRigType.R6 then
            HipHeight = 2
        end

        if not Humanoid.AutomaticScalingEnabled then
            return RootPart.Size.Y / 2 + HipHeight + 2 + Humanoid.CameraOffset.Y
        end

        local v1 = RootPart.Size.Y / 2 + 0.5

        return RootPart.Size.Y / 2 + HipHeight + v1 + Humanoid.CameraOffset.Y
    end

    return nil
end

function u39:onPlayerHeightChanged() -- Line: 100; upvalues: Players (val)
    if Players.LocalPlayer and Players.LocalPlayer.Character then
        self:setHeadScale(Players.LocalPlayer.Character)
    end
end

function u39:onScalingChanged() -- Line: 107; upvalues: VRService (val)
    if VRService.AutomaticScaling == Enum.VRScaling.World then
        if self.characterChangedConnection then
            return
        end

        self.characterChangedConnection = self.avatarUtil:connectLocalCharacterChanges(function(a1)
            -- Line: 111
            -- upvalues: self (val)
            self:setHeadScale(a1)
        end)

        return
    end

    if self.characterChangedConnection then
        self.characterChangedConnection:Disconnect()

        self.characterChangedConnection = nil
    end
end

return u39.new()