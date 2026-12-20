-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getAccessoryScale
-- Decompile time: 3.28 ms

local Players = game:GetService("Players")
local u107 = game:DefineFastFlag("HumanoidParentNil", false)
local u11 = {}
local u110 = nil
local u40 = nil

if not u107 then
    u110 = if not game:GetEngineFeature("AsyncRenamesUsedInLuaApps") then
        Players:CreateHumanoidModelFromDescription(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)
    else
        Players:CreateHumanoidModelFromDescriptionAsync(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)
    u40 = u110:FindFirstChildOfClass("Humanoid")

    assert(u40, "Humanoid must exist in character model")

    local BodyTypeScale = u40:FindFirstChild("BodyTypeScale")
    local BodyProportionScale = u40:FindFirstChild("BodyProportionScale")
    BodyTypeScale.Value = 0
    BodyProportionScale.Value = 0

    for k, v in pairs(u110:GetDescendants()) do
        if v:IsA("BasePart") then
            for i, j in v:GetChildren() do
                if j:IsA("Attachment") then
                    u11[j.Name] = (u40:GetBodyPartR15(v))
                end
            end
        end
    end
end

return function(a1, a2)
    -- Line: 43
    -- upvalues: u107 (val), u110 (ref), Players (val), u40 (ref), u11 (val)
    -- types: a1: userdata, a2: userdata
    if u107 and u110 == nil then
        u110 = if not game:GetEngineFeature("AsyncRenamesUsedInLuaApps") then
            Players:CreateHumanoidModelFromDescription(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)
        else
            Players:CreateHumanoidModelFromDescriptionAsync(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)
        u40 = u110:FindFirstChildOfClass("Humanoid")

        assert(u40, "Humanoid must exist in character model")

        local BodyTypeScale = u40:FindFirstChild("BodyTypeScale")
        local BodyProportionScale = u40:FindFirstChild("BodyProportionScale")
        BodyTypeScale.Value = 0
        BodyProportionScale.Value = 0

        for k, v in pairs(u110:GetDescendants()) do
            if v:IsA("BasePart") then
                for i, j in v:GetChildren() do
                    if j:IsA("Attachment") then
                        u11[j.Name] = (u40:GetBodyPartR15(v))
                    end
                end
            end
        end
    end

    if u40 == nil then
        return (Vector3.new(1, 1, 1))
    end

    return u40:GetAccessoryHandleScale(a1, u11[a2.Name])
end