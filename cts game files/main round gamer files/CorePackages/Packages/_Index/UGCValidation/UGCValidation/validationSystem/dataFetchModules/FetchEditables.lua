-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchEditables
-- Decompile time: 9.98 ms

local Parent = script.Parent.Parent.Parent
local createEditableInstancesForContext = require(Parent.util.createEditableInstancesForContext)
local getMeshSize = require(Parent.util.getMeshSize)
local SharedDataMember = require(Parent.validationSystem.ValidationEnums).SharedDataMember

require(Parent.util.Types)

local getFFlagUGCValidateEmissiveAreaChecksFixedAlgo = require(Parent.flags.getFFlagUGCValidateEmissiveAreaChecksFixedAlgo)
local u25 = {}

function u25.cleanup(a1) -- Line: 20; types: a1: table
    local v1
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if j.createdInValidation then
            j.editable:Destroy()
        end

        if j.isPBR ~= nil then
            for k, n in j do
                if typeof(n) == "table" and n.createdInValidation then
                    n.editable:Destroy()
                end
            end
        end

        v1[i] = nil
    end
end

local function getMeshData(a1, a2, a3)
    -- Line: 43
    -- upvalues: createEditableInstancesForContext (val), getMeshSize (val)
    -- types: a1: userdata, a2: boolean, a3: table
    local v1, v2 = createEditableInstancesForContext.getEditableInstanceInfo(a1:IsA("MeshPart") and a1.MeshContent or Content.fromUri(a1.MeshId), a3, "EditableMesh", a2)

    if not v1 then
        return false
    end

    local MeshSize = nil
    local Scale = nil

    if not a1:IsA("MeshPart") then
        if a1:IsA("SpecialMesh") then
            MeshSize = getMeshSize({editableMesh = v2.instance})
            Scale = a1.Scale
        end
    elseif a1.MeshContent.SourceType ~= Enum.ContentSourceType.Object then
        MeshSize = a1.MeshSize
        Scale = a1.Size / a1.MeshSize
    else
        MeshSize = getMeshSize({editableMesh = v2.instance})
        Scale = Vector3.new(1, 1, 1)
    end

    return true,
        {
            editable = v2.instance,
            createdInValidation = v2.created,
            originalSize = MeshSize,
            scale = Scale,
        }
end

local function getTextureData(a1, a2, a3)
    -- Line: 83
    -- upvalues: getFFlagUGCValidateEmissiveAreaChecksFixedAlgo (val), createEditableInstancesForContext (val)
    -- upvalues: u25 (val)
    -- types: a1: userdata, a2: boolean, a3: table
    local v1, v2, v3, v4
    local SurfaceAppearance = a1:FindFirstChildWhichIsA("SurfaceAppearance")

    if SurfaceAppearance == nil then
        v4 = {
            isPBR = false,
            Texture = if not a1:IsA("MeshPart") then
                Content.fromUri(a1.TextureId)
            else
                a1.TextureContent,
        }
    else
        v4 = {
            isPBR = true,
            ColorMap = SurfaceAppearance.ColorMapContent,
            MetalnessMap = SurfaceAppearance.MetalnessMapContent,
            NormalMap = SurfaceAppearance.NormalMapContent,
            RoughnessMap = SurfaceAppearance.RoughnessMapContent,
        }
        v4.EmissiveMask = SurfaceAppearance.EmissiveMaskContent
    end

    local v5 = {isPBR = v4.isPBR}

    if getFFlagUGCValidateEmissiveAreaChecksFixedAlgo() and SurfaceAppearance ~= nil then
        v5.EmissiveTint = SurfaceAppearance.EmissiveTint
        v5.EmissiveStrength = SurfaceAppearance.EmissiveStrength
    end

    local v6 = nil
    local v7 = nil

    for i, j in v4, v6, v7 do
        if not getFFlagUGCValidateEmissiveAreaChecksFixedAlgo() then
            if i ~= "isPBR" and j.SourceType ~= Enum.ContentSourceType.None then
                v1, v2 = createEditableInstancesForContext.getEditableInstanceInfo(j, a3, "EditableImage", a2)

                if not v1 then
                    u25.cleanup(v5)
                    return false
                end

                v3 = {editable = v2.instance, createdInValidation = v2.created}
                v5[i] = v3
            end
        elseif i ~= "isPBR"
            and i ~= "EmissiveTint"
            and i ~= "EmissiveStrength"
            and j.SourceType ~= Enum.ContentSourceType.None then
            v1, v2 = createEditableInstancesForContext.getEditableInstanceInfo(j, a3, "EditableImage", a2)

            if not v1 then
                u25.cleanup(v5)
                return false
            end

            v3 = {editable = v2.instance, createdInValidation = v2.created}
            v5[i] = v3
        end
    end

    return true, v5
end

local function getCageData(a1, a2, a3, a4)
    -- Line: 154
    -- upvalues: createEditableInstancesForContext (val), getMeshSize (val)
    -- types: a1: userdata, a2: boolean, a3: boolean, a4: table
    local ReferenceMeshContent, ReferenceOrigin

    if a2 or a1.ClassName ~= "WrapLayer" then
        ReferenceMeshContent = a1.CageMeshContent
        ReferenceOrigin = a1.CageOrigin
    else
        ReferenceMeshContent = a1.ReferenceMeshContent
        ReferenceOrigin = a1.ReferenceOrigin
    end

    local v1, v2 = createEditableInstancesForContext.getEditableInstanceInfo(ReferenceMeshContent, a4, "EditableMesh", a3)

    if v1 then
        return true,
            {
                editable = v2.instance,
                createdInValidation = v2.created,
                originalSize = getMeshSize({editableMesh = v2.instance}),
                origin = ReferenceOrigin,
            }
    end

    return false
end

local function getDataInstance(a1, a2)
    -- Line: 188
    -- upvalues: SharedDataMember (val)
    -- types: a1: userdata, a2: string
    local SpecialMesh = a1:IsA("MeshPart") and a1 or a1:FindFirstChildOfClass("SpecialMesh")

    if SpecialMesh then
        local BaseWrap = a1:FindFirstChildWhichIsA("BaseWrap")

        if a2 == SharedDataMember.renderMeshesData then
            return true, SpecialMesh
        end

        if a2 == SharedDataMember.meshTextures then
            local v1 = SpecialMesh:FindFirstChildWhichIsA("SurfaceAppearance") ~= nil
            local v2 = false

            if SpecialMesh.ClassName == "SpecialMesh" then
                v2 = SpecialMesh.TextureId ~= ""
            end

            local v3 = false

            if SpecialMesh.ClassName == "MeshPart" then
                v3 = SpecialMesh.TextureContent.SourceType ~= Enum.ContentSourceType.None
            end

            return v3 or v1 or v2, SpecialMesh
        end

        if a2 == SharedDataMember.outerCagesData and BaseWrap then
            return BaseWrap.CageMeshContent.SourceType ~= Enum.ContentSourceType.None, BaseWrap
        end

        if a2 == SharedDataMember.innerCagesData
            and BaseWrap
            and BaseWrap.ClassName == "WrapLayer" then
            return BaseWrap.ReferenceMeshContent.SourceType ~= Enum.ContentSourceType.None, BaseWrap
        end
    end

    return false
end

function u25.getDatas(a1, a2, a3, a4, a5)
    -- Line: 218
    -- upvalues: getDataInstance (val), SharedDataMember (val), getMeshData (val), getCageData (val)
    -- upvalues: getTextureData (val), u25 (val)
    -- types: a1: userdata, a2: string, a3: boolean, a4: table, a5: table
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}
    local Descendants = a1:GetDescendants()

    table.insert(Descendants, a1)

    local v9 = nil
    local v10 = nil
    local v11, v12, v13, v14 = a2, a3, a4, a5

    for i, j in Descendants, v9, v10 do
        v1, v2 = getDataInstance(j, v11)

        if v1 then
            v3 = nil
            v4 = nil

            if v11 == SharedDataMember.renderMeshesData then
                v5, v6 = getMeshData(v2, v12, v13)
                v3 = v5
                v4 = v6
            elseif v11 == SharedDataMember.innerCagesData or v11 == SharedDataMember.outerCagesData then
                v6, v7 = getCageData(v2, v11 == SharedDataMember.outerCagesData, v12, v13)
                v3 = v6
                v4 = v7
            elseif v11 == SharedDataMember.meshTextures then
                v5, v6 = getTextureData(v2, v12, v14)
                v3 = v5
                v4 = v6
            end

            if v3 and v4 ~= nil then
                v8[j.Name] = v4
                continue
            end

            u25.cleanup(v8)

            return
        end
    end

    return v8
end

return u25