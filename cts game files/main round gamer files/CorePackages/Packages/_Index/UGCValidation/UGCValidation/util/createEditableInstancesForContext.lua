-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createEditableInstancesForContext
-- Decompile time: 4.16 ms

local Parent = script.Parent.Parent
local u3 = {}
local AssetService = game:GetService("AssetService")
local UGCValidationService = game:GetService("UGCValidationService")

require(Parent.util.Types)

local destroyEditableInstances = require(Parent.util.destroyEditableInstances)

local function addEditableInstance(a1, a2, a3, a4, a5) -- Line: 13
    local editableMeshes = a1.editableMeshes

    if a5 == "EditableImage" then
        editableMeshes = a1.editableImages
    end

    if not editableMeshes[a2] then
        editableMeshes[a2] = {}
    end

    editableMeshes[a2][a3] = a4
end

local function createEditableInstanceFromId(a1, a2, a3)
    -- Line: 26
    -- upvalues: AssetService (val), UGCValidationService (val)
    local success, err = pcall(function()
        -- Line: 27
        -- upvalues: a3 (val), AssetService (upval), a1 (val), UGCValidationService (upval)
        if a3 == "EditableMesh" then
            return AssetService:CreateEditableMeshAsync(a1)
        end

        return UGCValidationService:CreateEditableImageOriginalSizeAsync(a1.Uri)
    end)

    if not success then
        return success, err
    end

    a2[a1.Uri] = err

    return true, {created = true, instance = err}
end

function u3.getEditableInstanceInfo(a1, a2, a3, a4) -- Line: 46; upvalues: createEditableInstanceFromId (val)
    local Object = nil

    if a4 then
        Object = a1.Object
    end

    if not Object then
        local Uri = a1.Uri

        if Uri and Uri ~= "" then
            Object = a2[Uri]

            if not Object then
                return createEditableInstanceFromId(a1, a2, a3)
            end
        end
    end

    return true, {created = false, instance = Object}
end

local function addContent(a1, a2, a3, a4) -- Line: 72
    a1[a2] = {content = a3, contentType = a4}
end

local function getTextureContentMap(a1, a2) -- Line: 79
    if a1:IsA("MeshPart") then
        a2.TextureID = {contentType = "EditableImage", content = a1.TextureContent}
        return
    end

    if a1:IsA("SpecialMesh") then
        a2.TextureId = {contentType = "EditableImage", content = Content.fromUri(a1.TextureId)}
        return
    end

    if a1:IsA("SurfaceAppearance") or a1:IsA("Decal") then
        a2.ColorMap = {contentType = "EditableImage", content = a1.ColorMapContent}
        a2.MetalnessMap = {contentType = "EditableImage", content = a1.MetalnessMapContent}
        a2.NormalMap = {contentType = "EditableImage", content = a1.NormalMapContent}
        a2.RoughnessMap = {contentType = "EditableImage", content = a1.RoughnessMapContent}
    end
end

local function getCageMeshContent(a1) -- Line: 118
    return a1.CageMeshContent
end

local function getMeshContentMap(a1, a2) -- Line: 122
    if a1:IsA("MeshPart") then
        a2.MeshId = {contentType = "EditableMesh", content = a1.MeshContent}
        return
    end

    if a1:IsA("WrapTarget") then
        a2.CageMeshId = {contentType = "EditableMesh", content = a1.CageMeshContent}
        return
    end

    if a1:IsA("WrapLayer") then
        a2.CageMeshId = {contentType = "EditableMesh", content = a1.CageMeshContent}
        a2.ReferenceMeshId = {contentType = "EditableMesh", content = a1.ReferenceMeshContent}

        return
    end

    if a1:IsA("SpecialMesh") then
        a2.MeshId = {contentType = "EditableMesh", content = Content.fromUri(a1.MeshId)}
        return
    end

    if a1:IsA("WrapTextureTransfer") then
        a2.ReferenceCageMeshContent = {contentType = "EditableMesh", content = a1.ReferenceCageMeshContent}
    end
end

function u3.getOrCreateEditableInstances(a1, a2, a3, a4)
    -- Line: 143
    -- upvalues: getMeshContentMap (val), getTextureContentMap (val), u3 (val)
    local contentType, editableMeshes, v1, v2
    local v3 = {}

    getMeshContentMap(a1, v3)
    getTextureContentMap(a1, v3)

    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a2, a4, a3

    for i, j in v3, v4, v5 do
        contentType = j.contentType
        v1, v2 = u3.getEditableInstanceInfo(j.content, v6, contentType, v7)

        if not v1 then
            return v1, v2
        end

        editableMeshes = v8.editableMeshes

        if contentType == "EditableImage" then
            editableMeshes = v8.editableImages
        end

        if not editableMeshes[v9] then
            editableMeshes[v9] = {}
        end

        editableMeshes[v9][i] = v2
    end

    return true
end

function u3.processAll(a1, a2)
    -- Line: 171
    -- upvalues: u3 (val), destroyEditableInstances (val)
    -- types: a1: table, a2: boolean?
    local Descendants, v1, v2
    local v3 = {editableMeshes = {}, editableImages = {}}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        Descendants = j:GetDescendants()
        table.insert(Descendants, j)

        for k, v in pairs(Descendants) do
            v1, v2 = u3.getOrCreateEditableInstances(v, v4, v3, v7)

            if not v1 then
                destroyEditableInstances(v3.editableMeshes, v3.editableImages)
                return false, {v2}
            end
        end
    end

    return true, v3
end

return u3