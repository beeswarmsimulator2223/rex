-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createIndividualBodyPartSchema
-- Decompile time: 2.81 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local Constants = require(Parent.Constants)
local R15plusUtils = require(Parent.util.R15plusUtils)
local flags = Parent.flags
local getFFlagUGCValidationEnforceHRDUpload = require(flags.getFFlagUGCValidationEnforceHRDUpload)
local u18 = {LeftHand = "LeftHand", RightHand = "RightHand"}

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: Constants (val), R15plusUtils (val), getFFlagUGCValidationEnforceHRDUpload (val), u18 (val)
    -- types: a2: string
    local v1 = Constants.ASSET_TYPE_INFO[a1].subParts[a2]
    local v2 = {ClassName = "MeshPart", Name = {a2}}
    local v3 = {}
    local v4 = {ClassName = "StringValue", Name = {"AvatarPartScaleType"}}
    local v5 = {ClassName = "WrapTarget"}
    local v6 = {}
    local v7 = a2 .. "WrapTarget"
    v6[1] = a2
    v6[2] = v7
    v6[3] = "WrapTarget"
    v5.Name = v6
    v6 = {ClassName = "SurfaceAppearance", _optional = true}
    local v8 = {"SurfaceAppearance"}
    v6.Name = v8
    v3[1] = v4
    v3[2] = v5
    v3[3] = v6
    v2._children = v3
    local _children = v2._children
    v5 = {ClassName = "Attachment"}
    v6 = {v1.rigAttachmentToParent.name}
    v5.Name = v6

    table.insert(_children, v5)

    for k in pairs(v1.otherAttachments) do
        table.insert(
            v2._children,
            {ClassName = "Attachment", Name = {k}}
        )
    end

    if R15plusUtils.checkFlagEnabledForAllowHrd() then
        table.insert(
            v2._children,
            {
                ClassName = "HumanoidRigDescription",
                Name = {"HumanoidRigDescription"},
                _optional = not getFFlagUGCValidationEnforceHRDUpload(),
            }
        )

        if u18[a2] ~= nil then
            table.insert(
                v2._children,
                {
                    ClassName = "DigitsRigDescription",
                    _optional = true,
                    Name = {"DigitsRigDescription", (("%*Description"):format(u18[a2]))},
                }
            )
        end

        v3 = R15plusUtils.getAvatarBoneSchema(a2)
        v4 = R15plusUtils.getNameWhitelistOfClassInSchema(v3, "Attachment")
        v6 = nil
        v8 = nil

        for i, j in v2._children, v6, v8 do
            if j.ClassName == "Attachment" and v4[j.Name[1]] then
                j._optional = true
            end

            if string.find(j.Name[1], "ShoulderRigAttachment") then
                if j._children == nil then
                    j._children = {}
                end

                table.insert(
                    j._children,
                    {
                        ClassName = "Attachment",
                        _optional = true,
                        Name = {R15plusUtils.JointRotationName},
                    }
                )
            end
        end

        for k2, n in (R15plusUtils.getNameWhitelistOfClassInSchema(v3, "Bone")) do
            if n then
                table.insert(
                    v2._children,
                    {ClassName = "Bone", _optional = true, _ignoreDescendants = true, Name = {k2}}
                )
            end
        end
    end

    return v2
end