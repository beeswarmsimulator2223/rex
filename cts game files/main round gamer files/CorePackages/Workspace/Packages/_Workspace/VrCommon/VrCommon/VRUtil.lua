-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.VRUtil
-- Decompile time: 2.71 ms

local Parent = (script:FindFirstAncestor("VrCommon")).Parent
local MockableProxyServices = require(Parent.MockableProxyServices)
local EngineFeature = game:GetEngineFeature("EnableVRUpdate3")
local VRService = MockableProxyServices.VRService

return {
    RayPlaneIntersection = function(a1, a2, a3) -- Line: 17
        local unit = a2.unit
        local Unit = a1.Unit
        local v1 = unit:Dot(Unit.Direction)

        if v1 == 0 then
            return nil
        end

        local v2 = unit:Dot(a3 - Unit.Origin) / v1

        if v2 < 0 then
            return nil
        end

        return Unit.Origin + Unit.Direction * v2
    end,
    GetUserCFrameWorldSpace = function(a1) -- Line: 35; upvalues: VRService (val)
        local UserCFrame = VRService:GetUserCFrame(a1)

        if not workspace.CurrentCamera.HeadLocked then
            UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head):Inverse() * UserCFrame
        end

        return workspace.CurrentCamera.CFrame
            * ((CFrame.new(UserCFrame.p * workspace.CurrentCamera.HeadScale))
                * (UserCFrame - UserCFrame.p))
    end,
    getCurrentControllerType = function() -- Line: 47; upvalues: EngineFeature (val), VRService (val)
        local VRDeviceName = EngineFeature and VRService.VRDeviceName or nil
        local v1 = VRDeviceName:match("Oculus")
            or VRDeviceName:match("Meta")
                or VRDeviceName:match("OpenXr") or VRDeviceName:match("OpenXR")

        if VRDeviceName:match("Vive") then
            return "Vive"
        end

        if VRDeviceName:match("Rift") then
            return "Rift"
        end

        if VRDeviceName:match("Index") then
            return "Index"
        end

        if v1 then
            return "Touch"
        end

        return "Rift"
    end,
}