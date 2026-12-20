-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.canPublishAssets
-- Decompile time: 6.49 ms

local Parent = script.Parent.Parent
local Promise = require(Parent.Parent.Promise)

game:DefineFastInt("UGCValidationCanPublishRequestPageSize", 50)
game:DefineFastInt("UGCValidationMaxAssetSizeAllowed", 500)

local APIUtil = require(Parent.util.APIUtil)
local Constants = require(Parent.Constants)
local getFStringUGCValidationReferenceMeshIdWhitelistForIEC = require(Parent.flags.getFStringUGCValidationReferenceMeshIdWhitelistForIEC)

require(Parent.util.Types)

local HttpService = game:GetService("HttpService")
local u44 = string.format("https://apis.%s", (APIUtil.getBaseDomain()))

local function getWhitelistIds() -- Line: 35; upvalues: getFStringUGCValidationReferenceMeshIdWhitelistForIEC (val)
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
    -- Line: 49
    -- upvalues: Promise (val), HttpService (val), Constants (val)
    -- types: a1: string, a2: table, a4: string?, a5: number?
    if #a2 == 0 then
        return Promise.resolve()
    end

    return Promise.new(function(a1_2, a2_2)
        -- Line: 59
        -- upvalues: HttpService (upval), a2 (val), a3 (val), a5 (val), a1 (val), Constants (upval), a4 (val)
        local v1 = HttpService:JSONEncode({assetIds = a2, restrictedEntities = a3, universeId = a5})
        local v2 = HttpService
        local v3 = {Method = "POST", Url = a1, Body = v1}
        local v4 = {[Constants.ExperienceAuthHeaderKey] = a4}
        v4[Constants.ContentType] = Constants.ApplicationJson
        v3.Headers = v4
        v2 = v2:RequestInternal(v3)

        v2:Start(function(a1, a2) -- Line: 76; upvalues: a1_2 (val), HttpService (upval), a2_2 (val)
            if a1 and a2.StatusCode == 200 then
                a1_2(HttpService:JSONDecode(a2.Body))
                return
            end

            a2_2()
        end)
    end)
end

return function(a1, a2, a3, a4, a5)
    -- Line: 86
    -- upvalues: u44 (val), createCanPublishPromise (val), Promise (val)
    -- upvalues: getFStringUGCValidationReferenceMeshIdWhitelistForIEC (val), getWhitelistIds (val)
    -- types: a3: string?, a4: number?, a5: boolean
    local v1, v2, v3, v4
    local FastInt = game:GetFastInt("UGCValidationCanPublishRequestPageSize")
    local FastInt_2 = game:GetFastInt("UGCValidationMaxAssetSizeAllowed")
    local v5 = u44 .. (if not a5 then "packages-api/v1/canPublish" else "packages-api/v1/rcc/canPublish")
    local v6 = {}
    local v7 = {}

    for i, j in a1 do
        if not v6[i] then
            v6[i] = true
            table.insert(v7, i)
        end
    end

    if FastInt_2 < #v7 then
        return {status = "tooManyAssets"}
    end

    local v8 = {}
    local v9 = {}
    local v10 = nil

    for k, n in v7, nil, v10 do
        table.insert(v9, n)

        if FastInt <= #v9 then
            table.insert(v8, (createCanPublishPromise(v5, v9, a2, a3, a4)))

            v9 = {}
        end
    end

    if #v9 > 0 then
        table.insert(v8, (createCanPublishPromise(v5, v9, a2, a3, a4)))
    end

    local v11, v12 = Promise.all(v8):await()

    if not v11 then
        return {status = "loadFailed"}
    end

    local v13 = if not (getFStringUGCValidationReferenceMeshIdWhitelistForIEC() ~= "") then
        {}
    else
        getWhitelistIds()
    local v14 = {}
    local v15 = nil
    local v16 = nil

    for m, i5 in v12, v15, v16 do
        v1 = nil
        v2 = nil

        for i6, i7 in i5.result, v1, v2 do
            v3 = a1[i6]

            if v3 then
                v4 = i7

                if v10 and not i7 and v13[i6] then
                    v4 = true
                end

                table.insert(
                    v14,
                    {assetId = i6, allowed = v4, entry = v3[1]}
                )
            end
        end
    end

    return {status = "ok", verdicts = v14}
end