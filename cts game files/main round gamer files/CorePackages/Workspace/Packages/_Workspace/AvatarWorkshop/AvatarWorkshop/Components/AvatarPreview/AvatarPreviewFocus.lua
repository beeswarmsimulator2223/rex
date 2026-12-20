-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.AvatarPreviewFocus
-- Decompile time: 4.35 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local FocusType = require(Parent.AvatarExperienceModel).Enums.FocusType
local u11 = {
    [FocusType.Legs] = {"RightUpperLeg", "LeftUpperLeg", "RightLowerLeg", "LeftLowerLeg", "RightFoot", "LeftFoot"},
}
u11[FocusType.Face] = {"Head"}
u11[FocusType.Arms] = {
    "UpperTorso",
    "RightUpperArm",
    "LeftUpperArm",
    "RightLowerArm",
    "LeftLowerArm",
    "RightHand",
    "LeftHand",
}
u11[FocusType.Head] = {"Head"}
u11[FocusType.Neck] = {"Head", "UpperTorso"}
u11[FocusType.Waist] = {"LowerTorso", "RightUpperLeg", "LeftUpperLeg"}
u11[FocusType.Shoulders] = {"Head", "RightUpperArm", "LeftUpperArm"}
local u49 = {[FocusType.Legs] = {"Right Leg", "Left Leg"}}
u49[FocusType.Face] = {"Head"}
u49[FocusType.Arms] = {"Torso", "Right Arm", "Left Arm"}
u49[FocusType.Head] = {"Head"}
u49[FocusType.Neck] = {"Head", "Torso"}
u49[FocusType.Waist] = {"Torso", "Right Leg", "Left Leg"}
u49[FocusType.Shoulders] = {"Head", "Right Arm", "Left Arm"}

return {
    getFocusParts = function(a1, a2, a3) -- Line: 42; upvalues: u49 (val), u11 (val); types: a1: userdata, a3: string
        local v1
        local v2 = (if a2 ~= Enum.HumanoidRigType.R6 then u11 else u49)[a3] or {}
        local v3 = {}

        for i, j in v2 do
            v1 = a1:FindFirstChild(j)

            if v1 and v1:IsA("BasePart") then
                table.insert(v3, v1)
            end
        end

        return v3
    end,
}