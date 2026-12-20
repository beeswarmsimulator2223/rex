-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.RigBuilder
-- Decompile time: 1.78 ms

local Players = game:GetService("Players")
return {
    createDefaultCharacter = function(a1) -- Line: 5; upvalues: Players (val); types: a1: boolean
        local v1

        for i, j in (if not game:GetEngineFeature("AsyncRenamesUsedInLuaApps") then game.Players:CreateHumanoidModelFromDescription(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15) else Players:CreateHumanoidModelFromDescriptionAsync(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)):GetDescendants() do
            if j:IsA("Decal") then
                j.Transparency = 1
            elseif j:IsA("MeshPart") then
                j.Transparency = 0
                j.CanCollide = false
            elseif j:IsA("Motor6D") and a1 then
                j:Destroy()
            end
        end

        return v1
    end,
}