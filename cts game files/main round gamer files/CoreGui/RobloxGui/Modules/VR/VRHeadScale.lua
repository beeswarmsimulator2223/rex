-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.VRHeadScale
-- Decompile time: 1.60 ms

local u0 = {SEATED_HEIGHT_RATIO = 0.8}

function u0.getSubjectHeight(a1) -- Line: 12
    local Humanoid = a1:FindFirstChild("Humanoid")

    if Humanoid and (Humanoid:GetState()) == Enum.HumanoidStateType.Dead then
        return nil
    end

    local RootPart = Humanoid and Humanoid.RootPart or a1:FindFirstChild("HumanoidRootPart")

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

function u0.computeHeadScale(a1, a2, a3) -- Line: 43; upvalues: u0 (val); types: a1: number, a2: number, a3: number
    if a2 < u0.SEATED_HEIGHT_RATIO * a3 then
        return a1 / a3
    end

    return a1 / a2
end

return u0