-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.applyCloseupPreviewPose
-- Decompile time: 0.84 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")).Parent
local EmoteUtility = require(Parent.Thumbnailing).EmoteUtility

return function(a1, a2) -- Line: 10; upvalues: EmoteUtility (val); types: a1: userdata, a2: string?
    local v1 = EmoteUtility.LoadKeyframesForPose(a1, if not a2 then nil else tonumber(a2), nil, true, true)

    if v1 then
        EmoteUtility.ApplyKeyframesForPose(a1, v1)
    else
        EmoteUtility.SetPlayerCharacterNeutralPose(a1)

        local Humanoid = a1:FindFirstChildOfClass("Humanoid")

        if Humanoid and Humanoid.RigType == Enum.HumanoidRigType.R6 then
            EmoteUtility.AdjustArmOnR6ForTool(a1)
        end
    end

    local RunService = game:GetService("RunService")
    RunService.PreAnimation:Wait()
    RunService.PostSimulation:Wait()
end