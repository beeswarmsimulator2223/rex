-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail
-- Decompile time: 4.73 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration.AvatarInventory)
require(AvatarWorkshop.Stores.AvatarStateTypes)

local wearOutfitAssets = require(AvatarWorkshop.Utils.wearOutfitAssets)

local function toColor(a1, a2) -- Line: 15; types: a1: string?, a2: userdata
    if a1 then
        return (Color3.fromHex(a1))
    end

    return a2
end

return function(a1) -- Line: 19; upvalues: wearOutfitAssets (val)
    local HumanoidDescription = Instance.new("HumanoidDescription")
    local bodyColor3s = a1.bodyColor3s
    local headColor3 = bodyColor3s.headColor3
    local HeadColor = HumanoidDescription.HeadColor
    HumanoidDescription.HeadColor = if not headColor3 then HeadColor else Color3.fromHex(headColor3)
    local torsoColor3 = bodyColor3s.torsoColor3
    local TorsoColor = HumanoidDescription.TorsoColor
    HumanoidDescription.TorsoColor = if not torsoColor3 then
        TorsoColor
    else
        Color3.fromHex(torsoColor3)
    local leftArmColor3 = bodyColor3s.leftArmColor3
    local LeftArmColor = HumanoidDescription.LeftArmColor
    HumanoidDescription.LeftArmColor = if not leftArmColor3 then
        LeftArmColor
    else
        Color3.fromHex(leftArmColor3)
    local rightArmColor3 = bodyColor3s.rightArmColor3
    local RightArmColor = HumanoidDescription.RightArmColor
    HumanoidDescription.RightArmColor = if not rightArmColor3 then
        RightArmColor
    else
        Color3.fromHex(rightArmColor3)
    local leftLegColor3 = bodyColor3s.leftLegColor3
    local LeftLegColor = HumanoidDescription.LeftLegColor
    HumanoidDescription.LeftLegColor = if not leftLegColor3 then
        LeftLegColor
    else
        Color3.fromHex(leftLegColor3)
    local rightLegColor3 = bodyColor3s.rightLegColor3
    local RightLegColor = HumanoidDescription.RightLegColor
    HumanoidDescription.RightLegColor = if not rightLegColor3 then
        RightLegColor
    else
        Color3.fromHex(rightLegColor3)
    local scales = a1.scales
    local height = scales.height or HumanoidDescription.HeightScale
    HumanoidDescription.HeightScale = height
    local width = scales.width or HumanoidDescription.WidthScale
    HumanoidDescription.WidthScale = width
    local head = scales.head or HumanoidDescription.HeadScale
    HumanoidDescription.HeadScale = head
    local depth = scales.depth or HumanoidDescription.DepthScale
    HumanoidDescription.DepthScale = depth
    local proportion = scales.proportion or HumanoidDescription.ProportionScale
    HumanoidDescription.ProportionScale = proportion
    local bodyType = scales.bodyType or HumanoidDescription.BodyTypeScale
    HumanoidDescription.BodyTypeScale = bodyType
    local v1 = wearOutfitAssets(HumanoidDescription, a1)

    return {
        humanoidDescription = HumanoidDescription,
        rigType = if a1.playerAvatarType ~= "R6" then
            Enum.HumanoidRigType.R15
        else
            Enum.HumanoidRigType.R6,
        gearId = v1,
    }
end