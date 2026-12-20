-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.ValidateMeshSizeProperty
-- Decompile time: 4.51 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local Analytics = require(Parent.Analytics)
local util = Parent.util
local floatEquals = require(Parent.util.floatEquals)

require(util.Types)

local pcallDeferred = require(util.pcallDeferred)
local getMeshSize = require(util.getMeshSize)
local getEditableMeshFromContext = require(util.getEditableMeshFromContext)
local FailureReasonsAccumulator = require(util.FailureReasonsAccumulator)
local v1 = {}

local function reportFailure(a1, a2, a3, a4)
    -- Line: 21
    -- upvalues: Analytics (val)
    -- types: a1: string, a2: string, a4: boolean
    if a4 and a3.isServer ~= nil and a3.isServer then
        error(a1)
    end

    Analytics.reportFailure(a2, nil, a3)

    return false, {a1}
end

local function vector3Equals(a1, a2) -- Line: 40; upvalues: floatEquals (val); types: a1: vector, a2: vector
    return floatEquals(a1.X, a2.X, 1e-05)
        and floatEquals(a1.Y, a2.Y, 1e-05) and floatEquals(a1.Z, a2.Z, 1e-05)
end

local function calculateMeshSize(a1, a2)
    -- Line: 45
    -- upvalues: getEditableMeshFromContext (val), reportFailure (val), Analytics (val), pcallDeferred (val)
    -- upvalues: getMeshSize (val)
    -- types: a1: userdata
    local u2 = {fieldName = "MeshId"}
    u2.fullName = a1:GetFullName()
    u2.contentId = a1.MeshId
    u2.context = a1.Name
    local v1, v2 = getEditableMeshFromContext(a1, "MeshId", a2)

    if not v1 then
        return reportFailure(string.format("Mesh for '%s' failed to load. Make sure the mesh exists and try again.", a1.Name), Analytics.ErrorType.validateMeshSizeProperty_FailedToLoadMesh, a2, false)
    end

    u2.editableMesh = v2
    local v3, v4 = pcallDeferred(
        function() -- Line: 68; upvalues: getMeshSize (upval), u2 (val)
            return getMeshSize(u2)
        end,
        a2
    )

    if not v3 then
        return reportFailure(string.format("Mesh for '%s' failed to load. Make sure the mesh exists and try again.", a1.Name), Analytics.ErrorType.validateMeshSizeProperty_FailedToLoadMesh, a2, true)
    end

    return true, nil, v4
end

local function validateInternal(a1, a2)
    -- Line: 83
    -- upvalues: calculateMeshSize (val), floatEquals (val), reportFailure (val), Analytics (val)
    -- types: a1: userdata
    local v1 = tick()
    local v2, v3, v4 = calculateMeshSize(a1, a2)

    if v2 and v4 then
        local MeshSize = a1.MeshSize

        if not floatEquals(MeshSize.X, v4.X, 1e-05)
            or not floatEquals(MeshSize.Y, v4.Y, 1e-05)
            or not floatEquals(MeshSize.Z, v4.Z, 1e-05) then
            return reportFailure(string.format("Calculated mesh size for %s does not match MeshSize property value", a1.Name), Analytics.ErrorType.validateMeshSizeProperty_Mismatch, a2, false)
        end

        Analytics.recordScriptTime(script.Name, v1, a2)

        return true
    end

    return v2, v3
end

function v1.validateSingleMeshPart(a1, a2) -- Line: 107; upvalues: validateInternal (val); types: a1: userdata
    if a2.allowEditableInstances then
        return true
    end

    return validateInternal(a1, a2)
end

function v1.validateBodyAsset(a1, a2)
    -- Line: 117
    -- upvalues: validateInternal (val), Analytics (val), FailureReasonsAccumulator (val), Constants (val)
    -- types: a1: userdata
    local v1, v2
    local v3 = tick()

    if a2.allowEditableInstances then
        return true
    end

    local assetTypeEnum = a2.assetTypeEnum

    if Enum.AssetType.DynamicHead == assetTypeEnum then
        local v4
        v2, v4 = validateInternal(a1, a2)

        Analytics.recordScriptTime(script.Name, v3, a2)

        return v2, v4
    end

    v2 = FailureReasonsAccumulator.new()

    for i in Constants.ASSET_TYPE_INFO[assetTypeEnum].subParts do
        v1 = a1:FindFirstChild(i)
        assert(v1)
        v2:updateReasons((validateInternal(v1, a2)))
    end

    Analytics.recordScriptTime(script.Name, v3, a2)

    return v2:getFinalResults()
end

return v1