-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.AvatarPreviewUtils
-- Decompile time: 5.72 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
require(AvatarWorkshop.Stores.AvatarStateTypes)

local v1 = {}

local function getLayeredClothingKey(a1) -- Line: 11; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetAccessories(false) do
        table.insert(v1, (("%*:%*:%*"):format(j.AssetId, j.Order or 0, j.Puffiness or 1)))
    end

    for k, n in a1:GetChildren() do
        if n:IsA("MakeupDescription") then
            table.insert(v1, (("makeup:%*:%*:%*"):format(n.MakeupType.Name, n.AssetId, n.Order)))
        end
    end

    table.sort(v1)

    return table.concat(v1, ",")
end

local function getBodyKey(a1) -- Line: 28; types: a1: userdata
    return (("%*,%*,%*,%*,%*,%*,"):format(a1.Head, a1.Torso, a1.LeftArm, a1.RightArm, a1.LeftLeg, a1.RightLeg))
        .. ("%*,%*,%*,%*,%*,%*"):format(a1.BodyTypeScale, a1.DepthScale, a1.HeadScale, a1.HeightScale, a1.ProportionScale, a1.WidthScale)
end

function v1.needsClusterComposition(a1, a2) -- Line: 38; upvalues: getLayeredClothingKey (val); types: a2: userdata?
    if a1.rigType ~= Enum.HumanoidRigType.R15 then
        return false
    end

    local humanoidDescription = a1.humanoidDescription
    local v1 = getLayeredClothingKey(humanoidDescription)

    if v1 == "" then
        return false
    end

    local v2 = true

    if a2 ~= nil then
        v2 = true

        if getLayeredClothingKey(a2) == v1 then
            v2 = (("%*,%*,%*,%*,%*,%*,"):format(a2.Head, a2.Torso, a2.LeftArm, a2.RightArm, a2.LeftLeg, a2.RightLeg))
                .. ("%*,%*,%*,%*,%*,%*"):format(a2.BodyTypeScale, a2.DepthScale, a2.HeadScale, a2.HeightScale, a2.ProportionScale, a2.WidthScale)
                ~= (("%*,%*,%*,%*,%*,%*,"):format(humanoidDescription.Head, humanoidDescription.Torso, humanoidDescription.LeftArm, humanoidDescription.RightArm, humanoidDescription.LeftLeg, humanoidDescription.RightLeg))
                    .. ("%*,%*,%*,%*,%*,%*"):format(humanoidDescription.BodyTypeScale, humanoidDescription.DepthScale, humanoidDescription.HeadScale, humanoidDescription.HeightScale, humanoidDescription.ProportionScale, humanoidDescription.WidthScale)
        end
    end

    return v2
end

function v1.disableChromeWindowDrag(a1) -- Line: 58; types: a1: userdata
    local v1 = a1:FindFirstAncestorOfClass("ScreenGui")
    local InputWrapper = v1 and v1:FindFirstChild("InputWrapper", true)

    if InputWrapper and InputWrapper:IsA("Frame") and InputWrapper.Interactable then
        InputWrapper.Interactable = false
        return InputWrapper
    end

    return nil
end

function v1.playIdleAnimation(a1) -- Line: 76; types: a1: userdata
    local Humanoid = a1:FindFirstChildOfClass("Humanoid")
    local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return nil
    end

    for i, j in Animator:GetPlayingAnimationTracks() do
        j:Stop(0)

        if j.Name == "AvatarPreviewIdle" then
            j:Destroy()
        end
    end

    local Animate = a1:FindFirstChild("Animate")
    local idle = Animate and Animate:FindFirstChild("idle")
    local Animation = idle and idle:FindFirstChildOfClass("Animation")

    if not Animation then
        return nil
    end

    local v1 = Animator:LoadAnimation(Animation)
    v1.Name = "AvatarPreviewIdle"
    v1.Looped = true

    v1:Play()

    return v1
end

return v1