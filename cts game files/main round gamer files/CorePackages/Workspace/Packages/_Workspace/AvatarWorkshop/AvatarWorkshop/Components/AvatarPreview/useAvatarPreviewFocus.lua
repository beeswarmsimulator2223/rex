-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarPreview.useAvatarPreviewFocus
-- Decompile time: 3.57 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local ModelViewport = require(Parent.ModelViewport)
local React = require(Parent.React)
local AvatarPreviewFocus = require(script.Parent.AvatarPreviewFocus)

require(AvatarWorkshop.Stores.AvatarStateTypes)
require(AvatarWorkshop.Constants.InventoryPagesData)

local u25 = {kind = "model"}

local function getBodyParts(a1) -- Line: 31; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("BasePart") and j.Name ~= "HumanoidRootPart" then
            table.insert(v1, j)
        end
    end

    return v1
end

local function resolveFocus(a1, a2, a3)
    -- Line: 41
    -- upvalues: AvatarPreviewFocus (val), getBodyParts (val), ModelViewport (val), u25 (val)
    -- types: a3: userdata
    local focusType = a1 and a1.focusType
    local v1 = ModelViewport.getPartsBounds(if not focusType then getBodyParts(a3) else AvatarPreviewFocus.getFocusParts(a3, a2.rigType, focusType))

    if not v1 then
        return u25
    end

    return {
        kind = "box",
        cframe = v1.cframe,
        size = v1.size,
        padding = if not a1 then nil else a1.focusPadding,
    }
end

local function getBodySignature(a1) -- Line: 58
    local humanoidDescription = a1.humanoidDescription
    return string.format("%s|%d|%d|%d|%d|%d|%d|%f|%f|%f|%f|%f|%f", tostring(a1.rigType), humanoidDescription.Head, humanoidDescription.Torso, humanoidDescription.LeftArm, humanoidDescription.RightArm, humanoidDescription.LeftLeg, humanoidDescription.RightLeg, humanoidDescription.HeightScale, humanoidDescription.WidthScale, humanoidDescription.DepthScale, humanoidDescription.HeadScale, humanoidDescription.BodyTypeScale, humanoidDescription.ProportionScale)
end

return function(a1, a2, a3) -- Line: 79; upvalues: React (val), u25 (val), resolveFocus (val); types: a3: userdata?
    local v1 = React.useRef(nil)

    if not a3 then
        v1.current = nil
        return u25
    end

    local humanoidDescription = a2.humanoidDescription
    local v2 = string.format("%s|%d|%d|%d|%d|%d|%d|%f|%f|%f|%f|%f|%f", tostring(a2.rigType), humanoidDescription.Head, humanoidDescription.Torso, humanoidDescription.LeftArm, humanoidDescription.RightArm, humanoidDescription.LeftLeg, humanoidDescription.RightLeg, humanoidDescription.HeightScale, humanoidDescription.WidthScale, humanoidDescription.DepthScale, humanoidDescription.HeadScale, humanoidDescription.BodyTypeScale, humanoidDescription.ProportionScale)
    local current = v1.current

    if not current or current.pageData ~= a1 or current.bodySignature ~= v2 then
        v1.current = {pageData = a1, bodySignature = v2, focus = resolveFocus(a1, a2, a3)}
    end

    return v1.current.focus
end