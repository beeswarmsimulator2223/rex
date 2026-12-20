-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.ValidationRulesUtil
-- Decompile time: 5.99 ms

local v1
local AvatarCreationService = game:GetService("AvatarCreationService")
local u5 = {
    rigAttachmentToParentMap = {
        Head = "NeckRigAttachment",
        UpperTorso = "WaistRigAttachment",
        LowerTorso = "RootRigAttachment",
        RightHand = "RightWristRigAttachment",
        RightLowerArm = "RightElbowRigAttachment",
        RightUpperArm = "RightShoulderRigAttachment",
        LeftHand = "LeftWristRigAttachment",
        LeftLowerArm = "LeftElbowRigAttachment",
        LeftUpperArm = "LeftShoulderRigAttachment",
        RightFoot = "RightAnkleRigAttachment",
        RightLowerLeg = "RightKneeRigAttachment",
        RightUpperLeg = "RightHipRigAttachment",
        LeftFoot = "LeftAnkleRigAttachment",
        LeftLowerLeg = "LeftKneeRigAttachment",
        LeftUpperLeg = "LeftHipRigAttachment",
    },
}

function u5:getRules() -- Line: 36; upvalues: AvatarCreationService (val)
    if not self.rules then
        self.rules = AvatarCreationService:GetValidationRules()
    end

    return self.rules
end

function u5.getBodyPartMaxTrianglesRule(a1, a2) -- Line: 44
    return a1:getRules().MeshRules.BodyPartMaxTriangles[a2]
end

function u5.getMakeupRules(a1) -- Line: 48
    local MakeupRules = a1:getRules().MakeupRules
    local v1 = {}

    for i, j in MakeupRules do
        if i ~= "ExcludeUVBounds" and i ~= "IncludeUVBounds" then
            v1[i] = j
        end
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for k, n in MakeupRules.ExcludeUVBounds, v3, v4 do
        if not v2[k] then
            v2[k] = {}
        end

        for m, i5 in n do
            table.insert(
                v2[k],
                {isIncludeBound = false, MinBound = i5.MinBound, MaxBound = i5.MaxBound}
            )
        end
    end

    v3 = nil
    v4 = nil

    for i6, i7 in MakeupRules.IncludeUVBounds, v3, v4 do
        if not v2[i6] then
            v2[i6] = {}
        end

        table.insert(
            v2[i6],
            {isIncludeBound = true, MinBound = i7.MinBound, MaxBound = i7.MaxBound}
        )
    end

    v1.AssetUVBounds = v2

    return v1
end

function u5.getAccessoryRules(a1, a2) -- Line: 89
    local v1
    local AccessoryRules = a1:getRules().AccessoryRules
    local v2 = nil
    local v3 = nil

    for i, j in AccessoryRules, v2, v3 do
        v1 = {rigidAllowed = j.RigidAllowed, attachmentNames = {}, bounds = {}}

        for k, n in j.Attachments do
            table.insert(v1.attachmentNames, n.Name)

            v1.bounds[n.Name] = {size = n.Size, offset = n.Offset}
        end

        v4[i] = v1
    end
end

function u5.getBodyPartRules(a1, a2) -- Line: 107; upvalues: u5 (val)
    local bounds, otherAttachments, v1, v2, v3, v4, v5, v6, v7
    local BodyPartRules = a1:getRules().BodyPartRules
    local v8 = nil
    local v9 = nil

    for i, j in BodyPartRules, v8, v9 do
        v6 = {isBodyPart = true, bounds = {}, subParts = {}}

        for k, n in j.Bounds do
            bounds = v6.bounds
            v4 = {minSize = n.MinSize, maxSize = n.MaxSize}
            bounds[k] = v4
        end

        v7 = nil
        v2 = nil

        for m, i5 in j.SubParts, v7, v2 do
            v3 = {rigAttachmentToParent = {}, otherAttachments = {}}
            v4 = u5.rigAttachmentToParentMap[m]

            for i6, i7 in i5 do
                if v4 ~= i6 then
                    otherAttachments = v3.otherAttachments
                    v5 = {bounds = {min = i7.LowerBound, max = i7.UpperBound}}
                    otherAttachments[i6] = v5
                else
                    v3.rigAttachmentToParent = {name = i6, bounds = {min = i7.LowerBound, max = i7.UpperBound}}
                end
            end

            v6.subParts[m] = v3
        end

        v1[i] = v6
    end
end

function u5.getFullBodyRulesBounds(a1) -- Line: 150
    local v1
    local v2 = {}

    for i, j in a1:getRules().FullBodyRules.Bounds do
        v1 = {minSize = j.MinSize, maxSize = j.MaxSize}
        v2[i] = v1
    end

    return v2
end

function u5.getLCSizeLimit(a1, a2, a3) -- Line: 161; upvalues: u5 (val); types: a1: table, a3: userdata
    for i, j in u5:getRules().AccessoryRules[a2].Attachments do
        if a3:FindFirstChild(j.Name) then
            return true, j.Size
        end
    end

    return false, nil
end

return u5