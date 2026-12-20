-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.AssetQualityValidationClient
-- Decompile time: 7.10 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local createUGCBodyPartFolders = require(Parent.util.createUGCBodyPartFolders)
local fixUpPreValidation = require(Parent.util.fixUpPreValidation)
local HttpService = game:GetService("HttpService")
local u20 = {}

function u20.getAssetQualityService() -- Line: 13
    return game:GetService("AssetQualityService")
end

function u20.buildSettings(a1) -- Line: 17; upvalues: HttpService (val)
    local v1 = {ConsumerName = a1.source}

    if a1.intendedBundleType then
        v1.IntendedBundleTypeId = tostring(a1.intendedBundleType.Value)
    end

    if a1.validateSingleAssetsInBundle then
        v1.ValidateSingleAssetsInBundle = "true"
    end

    if a1.backendConfigs then
        v1.LegacyValidationConfigs = HttpService:JSONEncode({
            allowedCreators = a1.backendConfigs.restrictedUserIds,
            universeId = a1.backendConfigs.universeId,
            isUserInTrustedCreatorProgram = a1.backendConfigs.isUserInTrustedCreatorProgram,
            isEmissiveAllowed = a1.backendConfigs.isEmissiveAllowed,
        })
    end

    local v2 = {postQualitySteps = {"validation"}, options = v1}

    if a1.mode then
        v2.mode = a1.mode
    end

    return v2
end

function u20.createSingleAssetInput(a1, a2) -- Line: 46; upvalues: fixUpPreValidation (val); types: a1: userdata
    local success, err = pcall(fixUpPreValidation, a1)

    if not success then
        error(err, 0)
    end

    local Model = Instance.new("Model")
    Model.Name = a1.Name
    err.Parent = Model

    return {model = Model, assetType = a2}
end

function u20.createBodyInputs(a1, a2, a3)
    -- Line: 62
    -- upvalues: fixUpPreValidation (val), createUGCBodyPartFolders (val)
    -- types: a1: userdata, a3: string
    local u5 = fixUpPreValidation(a1)
    local u6 = {}
    local success, err = pcall(function()
        -- Line: 69
        -- upvalues: createUGCBodyPartFolders (upval), u5 (val), a2 (val), a3 (val), u6 (val)
        local Model
        local v1 = createUGCBodyPartFolders(u5, a2, a3, true)
        local v2 = nil
        local v3 = nil

        for i, j in v1, v2, v3 do
            Model = Instance.new("Model")

            for k, n in j do
                n.Parent = Model
            end

            table.insert(
                u6,
                {model = Model, assetType = i}
            )
        end
    end)

    u5:Destroy()

    if not success then
        for i, j in u6 do
            j.model:Destroy()
        end

        error(err, 0)
    end

    return u6
end

function u20.fetch(a1, a2) -- Line: 89; upvalues: u20 (val), HttpService (val); types: a1: table
    local v1
    local u4 = u20.getAssetQualityService()
    local u5 = {}
    local u6 = {}

    for i, j in a1 do
        table.insert(u5, j.model)
        table.insert(u6, j.assetType.Value)
    end

    local success, err = pcall(function()
        -- Line: 100
        -- upvalues: u4 (val), u5 (val), u6 (val), u20 (upval), a2 (val), HttpService (upval)
        local validationRawJson
        local v1 = u4:FetchAssetQualityValidationRawFromModelsAsync(u5, u6, (u20.buildSettings(a2)))

        if typeof(v1) == "table" and typeof(v1.error) == "string" then
            local taskId_2 = if typeof(v1.taskId) ~= "string" then nil else v1.taskId
            error(if not taskId_2 then v1.error else ("%* (taskId: %*)"):format(v1.error, taskId_2), 0)
        end

        if typeof(if typeof(v1) ~= "table" then nil else v1.validationRawJson) ~= "string" then
            error("AssetQualityService returned no validationRawJson", 0)
        end

        local v2 = HttpService
        local success, err = pcall(HttpService.JSONDecode, v2, validationRawJson)

        if not success or typeof(err) ~= "table" then
            error("Failed to decode validationRawJson from AssetQualityService", 0)
        end

        return err
    end)

    for k, n in a1 do
        n.model:Destroy()
    end

    if not success then
        error(err, 0)
    end

    local v2 = true

    if #a1 ~= 1 then
        v2 = a2.validateSingleAssetsInBundle == true
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for m, i5 in err, v4, v5 do
        v1 = {validationData = i5}
        v1.assetType = if not v2 then nil else if not v6[m] then nil else v6[m].assetType

        table.insert(v3, v1)
    end

    return v3
end

return u20