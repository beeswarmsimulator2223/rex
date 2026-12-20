-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.avatarFloorPosition
-- Decompile time: 1.09 ms

local function heightForCharacter(a1) -- Line: 15; types: a1: userdata
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")

    if Humanoid ~= nil and HumanoidRootPart ~= nil and HumanoidRootPart:IsA("BasePart") then
        local v1 = Humanoid.HipHeight + 0.5 * HumanoidRootPart.Size.Y

        if Humanoid.RigType == Enum.HumanoidRigType.R6 then
            local v2 = a1:FindFirstChild("Left Leg")

            if v2 ~= nil and v2:IsA("BasePart") then
                v1 = v1 + v2.Size.Y
            end
        end

        return v1
    end

    return nil
end

return {
    heightForCharacter = heightForCharacter,
    positionOnFloor = function(a1, a2, a3)
        -- Line: 34
        -- upvalues: heightForCharacter (val)
        -- types: a1: userdata, a2: number, a3: userdata?
        local v1 = a3 or CFrame.new()
        local v2 = heightForCharacter(a1)

        if v2 == nil then
            a1:PivotTo(v1 * CFrame.new(a2, 0, 0) * (CFrame.Angles(0, 3.141592653589793, 0)))
            return
        end

        local HumanoidRootPart = a1:FindFirstChild("HumanoidRootPart")
        HumanoidRootPart.Anchored = true
        a1.PrimaryPart = HumanoidRootPart

        a1:PivotTo(v1 * CFrame.new(a2, v2, 0) * (CFrame.Angles(0, 3.141592653589793, 0)))
    end,
}