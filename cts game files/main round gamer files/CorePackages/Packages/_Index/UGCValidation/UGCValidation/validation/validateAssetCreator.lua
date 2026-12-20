-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateAssetCreator
-- Decompile time: 17.54 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Parent.Promise)

game:DefineFastInt("UGCValidationCanPublishRequestPageSize", 50)
game:DefineFastInt("UGCValidationMaxAssetSizeAllowed", 500)

local Analytics = require(Parent.Analytics)
local APIUtil = require(Parent.util.APIUtil)

require(Parent.util.Types)

local HttpService = game:GetService("HttpService")
local u40 = string.format("https://apis.%s", (APIUtil.getBaseDomain()))
local FastInt = game:GetFastInt("UGCValidationCanPublishRequestPageSize")
local FastInt_2 = game:GetFastInt("UGCValidationMaxAssetSizeAllowed")
local Constants = require(Parent.Constants)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local getFStringUGCValidationReferenceMeshIdWhitelistForIEC = require(Parent.flags.getFStringUGCValidationReferenceMeshIdWhitelistForIEC)
local getFFlagUGCValidateRejectUnsupportedCreatorTypes = require(Parent.flags.getFFlagUGCValidateRejectUnsupportedCreatorTypes)

local function getWhitelistIds() -- Line: 36; upvalues: getFStringUGCValidationReferenceMeshIdWhitelistForIEC (val)
    local v1 = {}
    local v2 = getFStringUGCValidationReferenceMeshIdWhitelistForIEC()

    if #v2 == 0 then
        return v1
    end

    for i in string.gmatch(v2, "([^,%s]+)") do
        v1[i] = true
    end

    return v1
end

local function createCanPublishPromise(a1, a2, a3, a4, a5)
    -- Line: 50
    -- upvalues: Promise (val), HttpService (val), Constants (val)
    if #a2 == 0 then
        return Promise.resolve()
    end

    return Promise.new(function(a1_2, a2_2)
        -- Line: 54
        -- upvalues: HttpService (upval), a2 (val), a3 (val), a5 (val), a1 (val), Constants (upval), a4 (val)
        local v1 = HttpService:JSONEncode({assetIds = a2, restrictedEntities = a3, universeId = a5})
        local v2 = HttpService
        local v3 = {Method = "POST", Url = a1, Body = v1}
        local v4 = {[Constants.ExperienceAuthHeaderKey] = a4}
        v4[Constants.ContentType] = Constants.ApplicationJson
        v3.Headers = v4
        v2 = v2:RequestInternal(v3)

        v2:Start(function(a1, a2) -- Line: 71; upvalues: HttpService (upval), a1_2 (val), a2_2 (val)
            if a1 and a2.StatusCode == 200 then
                a1_2((HttpService:JSONDecode(a2.Body)))
                return
            end

            a2_2()
        end)
    end)
end

return function(a1, a2)
    -- Line: 83
    -- upvalues: getFFlagUGCValidateRejectUnsupportedCreatorTypes (val), u40 (val), FailureReasonsAccumulator (val)
    -- upvalues: FastInt_2 (val), Analytics (val), FastInt (val), Promise (val), HttpService (val), Constants (val)
    -- upvalues: getFStringUGCValidationReferenceMeshIdWhitelistForIEC (val), getWhitelistIds (val)
    local u328, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local isServer = a2.isServer
    local restrictedUserIds = if not a2.restrictedUserIds then {} else a2.restrictedUserIds
    local token = a2.token
    local universeId = a2.universeId

    if not getFFlagUGCValidateRejectUnsupportedCreatorTypes() then
        local v15 = {User = {}, Group = {}}

        for i, v in ipairs(restrictedUserIds) do
            v4 = v15[v.creatorType]
            v4[(tonumber(v.id))] = true
        end

        u328 = u40 .. (if not isServer then "packages-api/v1/canPublish" else "packages-api/v1/rcc/canPublish")
        v12 = FailureReasonsAccumulator.new()
        v13 = {}
        v14 = {}
        v3 = 0

        for i2, j in a1 do
            if not v13[i2] then
                v3 = v3 + 1
                v13[i2] = true
            end
        end

        if FastInt_2 < v3 then
            Analytics.reportFailure(Analytics.ErrorType.validateAssetCreator_TooManyDependencies, nil, a2)
            return false,
                {
                    "Upload of model has too many children assets (Meshes, Textures, etc.) and cannot be processed as is. You need to rearrange the model.",
                }
        end

        u317 = {}
        v5 = nil
        v6 = nil
        v2, v1 = a2, a1

        for k, n in v13, v5, v6 do
            table.insert(u317, k)

            if FastInt <= #u317 then
                table.insert(
                    v14,
                    if #u317 ~= 0 then
                        Promise.new(function(a1, a2)
                            -- Line: 54
                            -- upvalues: HttpService (upval), u317 (val), restrictedUserIds (val), universeId (val)
                            -- upvalues: u328 (val), Constants (upval), token (val)
                            local v1 = HttpService:JSONEncode({
                                assetIds = u317,
                                restrictedEntities = restrictedUserIds,
                                universeId = universeId,
                            })
                            local v2 = HttpService
                            local v3 = {Method = "POST", Url = u328, Body = v1}
                            local v4 = {[Constants.ExperienceAuthHeaderKey] = token}
                            v4[Constants.ContentType] = Constants.ApplicationJson
                            v3.Headers = v4
                            v2 = v2:RequestInternal(v3)

                            v2:Start(function(a1_2, a2_2)
                                -- Line: 71
                                -- upvalues: HttpService (upval), a1 (val), a2 (val)
                                if a1_2 and a2_2.StatusCode == 200 then
                                    a1((HttpService:JSONDecode(a2_2.Body)))
                                    return
                                end

                                a2()
                            end)
                        end)
                    else
                        Promise.resolve()
                )

                local u317 = {}
            end
        end

        if #u317 > 0 then
            table.insert(
                v14,
                if #u317 ~= 0 then
                    Promise.new(function(a1, a2)
                        -- Line: 54
                        -- upvalues: HttpService (upval), u317 (val), restrictedUserIds (val), universeId (val)
                        -- upvalues: u328 (val), Constants (upval), token (val)
                        local v1 = HttpService:JSONEncode({
                            assetIds = u317,
                            restrictedEntities = restrictedUserIds,
                            universeId = universeId,
                        })
                        local v2 = HttpService
                        local v3 = {Method = "POST", Url = u328, Body = v1}
                        local v4 = {[Constants.ExperienceAuthHeaderKey] = token}
                        v4[Constants.ContentType] = Constants.ApplicationJson
                        v3.Headers = v4
                        v2 = v2:RequestInternal(v3)

                        v2:Start(function(a1_2, a2_2) -- Line: 71; upvalues: HttpService (upval), a1 (val), a2 (val)
                            if a1_2 and a2_2.StatusCode == 200 then
                                a1((HttpService:JSONDecode(a2_2.Body)))
                                return
                            end

                            a2()
                        end)
                    end)
                else
                    Promise.resolve()
            )
        end

        v4, v5 = Promise.all(v14):await()

        if not v4 then
            Analytics.reportFailure(Analytics.ErrorType.validateAssetCreator_FailedToLoad, nil, v2)
            return false,
                {
                    "Failed to load detailed information for model assets. Make sure all model assets exist and try again.",
                }
        end

        v7 = if not (getFStringUGCValidationReferenceMeshIdWhitelistForIEC() ~= "") then
            {}
        else
            getWhitelistIds()
        v8 = nil
        v9 = nil

        for m, i5 in v5, v8, v9 do
            for k2, i6 in pairs(i5.result) do
                v10 = i6

                if v6 then
                    v10 = i6 or v7[k2]
                end

                if not v10 then
                    Analytics.reportFailure(Analytics.ErrorType.validateAssetCreator_DependencyNotOwnedByCreator, nil, v2)
                end

                v11 = v1[k2]
                v12:updateReasons(
                    v10,
                    {
                        (string.format("%s.%s ( %s ) being used is not owned by the experience creator or player. You can only publish assets that you own.", v11.instance:GetFullName(), v11.fieldName, k2)),
                    }
                )
            end
        end

        return v12:getFinalResults()
    end

    for i7, i8 in restrictedUserIds do
        if i8.creatorType == "Experience" then
            return false,
                {
                    (("Experience creators are not supported. CreatorType: Experience, CreatorId: %*."):format((tostring(i8.id)))),
                }
        end

        if i8.creatorType ~= "User" and i8.creatorType ~= "Group" then
            return false,
                {
                    (("Unsupported creator type. CreatorType: %*, CreatorId: %*."):format(tostring(i8.creatorType), (tostring(i8.id)))),
                }
        end
    end

    u328 = u40 .. (if not isServer then "packages-api/v1/canPublish" else "packages-api/v1/rcc/canPublish")
    v12 = FailureReasonsAccumulator.new()
    v13 = {}
    v14 = {}
    v3 = 0

    for i9, i10 in a1 do
        if not v13[i9] then
            v3 = v3 + 1
            v13[i9] = true
        end
    end

    if FastInt_2 < v3 then
        Analytics.reportFailure(Analytics.ErrorType.validateAssetCreator_TooManyDependencies, nil, a2)
        return false,
            {
                "Upload of model has too many children assets (Meshes, Textures, etc.) and cannot be processed as is. You need to rearrange the model.",
            }
    end

    u317 = {}
    v5 = nil
    v6 = nil
    v2, v1 = a2, a1

    for i11, i12 in v13, v5, v6 do
        table.insert(u317, i11)

        if FastInt <= #u317 then
            table.insert(
                v14,
                if #u317 ~= 0 then
                    Promise.new(function(a1, a2)
                        -- Line: 54
                        -- upvalues: HttpService (upval), u317 (val), restrictedUserIds (val), universeId (val)
                        -- upvalues: u328 (val), Constants (upval), token (val)
                        local v1 = HttpService:JSONEncode({
                            assetIds = u317,
                            restrictedEntities = restrictedUserIds,
                            universeId = universeId,
                        })
                        local v2 = HttpService
                        local v3 = {Method = "POST", Url = u328, Body = v1}
                        local v4 = {[Constants.ExperienceAuthHeaderKey] = token}
                        v4[Constants.ContentType] = Constants.ApplicationJson
                        v3.Headers = v4
                        v2 = v2:RequestInternal(v3)

                        v2:Start(function(a1_2, a2_2) -- Line: 71; upvalues: HttpService (upval), a1 (val), a2 (val)
                            if a1_2 and a2_2.StatusCode == 200 then
                                a1((HttpService:JSONDecode(a2_2.Body)))
                                return
                            end

                            a2()
                        end)
                    end)
                else
                    Promise.resolve()
            )

            local u317 = {}
        end
    end

    if #u317 > 0 then
        table.insert(
            v14,
            if #u317 ~= 0 then
                Promise.new(function(a1, a2)
                    -- Line: 54
                    -- upvalues: HttpService (upval), u317 (val), restrictedUserIds (val), universeId (val), u328 (val)
                    -- upvalues: Constants (upval), token (val)
                    local v1 = HttpService:JSONEncode({
                        assetIds = u317,
                        restrictedEntities = restrictedUserIds,
                        universeId = universeId,
                    })
                    local v2 = HttpService
                    local v3 = {Method = "POST", Url = u328, Body = v1}
                    local v4 = {[Constants.ExperienceAuthHeaderKey] = token}
                    v4[Constants.ContentType] = Constants.ApplicationJson
                    v3.Headers = v4
                    v2 = v2:RequestInternal(v3)

                    v2:Start(function(a1_2, a2_2) -- Line: 71; upvalues: HttpService (upval), a1 (val), a2 (val)
                        if a1_2 and a2_2.StatusCode == 200 then
                            a1((HttpService:JSONDecode(a2_2.Body)))
                            return
                        end

                        a2()
                    end)
                end)
            else
                Promise.resolve()
        )
    end

    v4, v5 = Promise.all(v14):await()

    if not v4 then
        Analytics.reportFailure(Analytics.ErrorType.validateAssetCreator_FailedToLoad, nil, v2)
        return false,
            {
                "Failed to load detailed information for model assets. Make sure all model assets exist and try again.",
            }
    end

    v7 = if not (getFStringUGCValidationReferenceMeshIdWhitelistForIEC() ~= "") then
        {}
    else
        getWhitelistIds()
    v8 = nil
    v9 = nil

    for i13, i14 in v5, v8, v9 do
        for k3, i15 in pairs(i14.result) do
            v10 = i15

            if v6 then
                v10 = i15 or v7[k3]
            end

            if not v10 then
                Analytics.reportFailure(Analytics.ErrorType.validateAssetCreator_DependencyNotOwnedByCreator, nil, v2)
            end

            v11 = v1[k3]
            v12:updateReasons(
                v10,
                {
                    (string.format("%s.%s ( %s ) being used is not owned by the experience creator or player. You can only publish assets that you own.", v11.instance:GetFullName(), v11.fieldName, k3)),
                }
            )
        end
    end

    return v12:getFinalResults()
end