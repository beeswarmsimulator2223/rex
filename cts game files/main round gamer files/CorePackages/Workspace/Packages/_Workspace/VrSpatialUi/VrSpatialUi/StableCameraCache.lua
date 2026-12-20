-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrSpatialUi.VrSpatialUi.StableCameraCache
-- Decompile time: 2.39 ms

local Parent = (script:FindFirstAncestor("VrSpatialUi")).Parent
local VRUtil = require(Parent.VrCommon).VRUtil
local u16 = game:DefineFastInt("SpatialUIHeadLookDotNoMovementThreshold", 990) / 1000
local u17 = {}
u17.__index = u17

function u17.getCurrentStableCameraCFrame(a1) -- Line: 18
    return a1.lastCameraCFrame
end

function u17.updateAndCheckCameraMoved(a1) -- Line: 22; upvalues: VRUtil (val), u16 (val)
    local v1 = VRUtil.GetUserCFrameWorldSpace(Enum.UserCFrame.Head)

    if not a1.lastUserHeadCFrame then
        a1.lastUserHeadCFrame = v1
        a1.lastCameraCFrame = workspace.CurrentCamera.CFrame

        return true
    end

    local v2 = workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable
    local v3 = (a1.lastUserHeadCFrame.LookVector:Dot(v1.LookVector)) < u16

    if v2 and not v3 then
        return false
    end

    a1.lastUserHeadCFrame = v1
    a1.lastCameraCFrame = workspace.CurrentCamera.CFrame

    return true
end

function u17.new() -- Line: 44; upvalues: u17 (val)
    local v1 = {}
    setmetatable(v1, u17)

    return v1
end

return u17