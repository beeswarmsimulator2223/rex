-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Scene3DSnapshot.storeFaceExpressions
-- Decompile time: 1.71 ms

local u0 = {
    "ChinRaiser",
    "ChinRaiserUpperLip",
    "Corrugator",
    "EyesLookDown",
    "EyesLookLeft",
    "EyesLookRight",
    "EyesLookUp",
    "FlatPucker",
    "Funneler",
    "JawDrop",
    "JawLeft",
    "JawRight",
    "LeftBrowLowerer",
    "LeftCheekPuff",
    "LeftCheekRaiser",
    "LeftDimpler",
    "LeftEyeClosed",
    "LeftEyeUpperLidRaiser",
    "LeftInnerBrowRaiser",
    "LeftLipCornerDown",
    "LeftLipCornerPuller",
    "LeftLipStretcher",
    "LeftLowerLipDepressor",
    "LeftNoseWrinkler",
    "LeftOuterBrowRaiser",
    "LeftUpperLipRaiser",
    "LipPresser",
    "LipsTogether",
    "LowerLipSuck",
    "MouthLeft",
    "MouthRight",
    "Pucker",
    "RightBrowLowerer",
    "RightCheekPuff",
    "RightCheekRaiser",
    "RightDimpler",
    "RightEyeClosed",
    "RightEyeUpperLidRaiser",
    "RightInnerBrowRaiser",
    "RightLipCornerDown",
    "RightLipCornerPuller",
    "RightLipStretcher",
    "RightLowerLipDepressor",
    "RightNoseWrinkler",
    "RightOuterBrowRaiser",
    "RightUpperLipRaiser",
    "TongueDown",
    "TongueOut",
    "TongueUp",
    "UpperLipSuck",
}

local function storeFaceControls(a1) -- Line: 64; upvalues: u0 (val); types: a1: userdata
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in u0, v2, v3 do
        v1 = v4[j]
        v4:SetAttribute("Scene3DFace_" .. j, if type(v1) ~= "number" then nil else if v1 == 0 then nil else v1)
    end
end

return {
    FACS_ATTRIBUTE_PREFIX = "Scene3DFace_",
    storeFaceExpressions = function(a1) -- Line: 75; upvalues: storeFaceControls (val); types: a1: userdata
        if a1:IsA("FaceControls") then
            storeFaceControls(a1)
        end

        for i, j in a1:GetDescendants() do
            if j:IsA("FaceControls") then
                storeFaceControls(j)
            end
        end
    end,
    FACS_PROPERTIES = u0,
}