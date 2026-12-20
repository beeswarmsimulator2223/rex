-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.DescendantIdsNotMissing.DescendantIdsNotMissing
-- Decompile time: 12.79 ms

local UGCValidationService = game:GetService("UGCValidationService")
local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local ParseContentIds = require(Parent.util.ParseContentIds)

require(Parent.util.Types)

local UnpublishedDependencies = require(Parent.util.UnpublishedDependencies)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local getFFlagUGCValidateAllowAnimationVersionPins = require(Parent.flags.getFFlagUGCValidateAllowAnimationVersionPins)
local getFFlagUGCValidateCheckDescendantIdsLoadable = require(Parent.flags.getFFlagUGCValidateCheckDescendantIdsLoadable)
local getFFlagUGCValidateVersionedContentIds = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)

local function hasEditableBacking(a1, a2) -- Line: 16; upvalues: Constants (val); types: a1: userdata, a2: string
    local v1 = Constants.CONTENT_ID_EDITABLE_PROPERTY[a1.ClassName]
    local v2 = v1 and v1[a2]

    if not v2 then
        return false
    end

    return a1[v2].SourceType == Enum.ContentSourceType.Object
end

local function canLoadAsset(a1) -- Line: 25; upvalues: UGCValidationService (val); types: a1: string
    local success, err = pcall(function() -- Line: 26; upvalues: UGCValidationService (upval), a1 (val)
        return UGCValidationService:CanLoadAsset(a1)
    end)
    return success and err
end

local function reportUnloadable(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: ErrorSourceStrings (val)
    -- types: a2: boolean, a3: string
    if a2 then
        a1:fetchError((string.format("Failed to load asset referenced by %s.%s. Make sure the asset exists and try again.", a4.instance:GetFullName(), a4.fieldName)))
        return
    end

    a1:fail(
        ErrorSourceStrings.Keys.AssetDoesNotExist,
        {AssetId = a3, InstancePath = a4.instance:GetFullName()}
    )
end

return {
    categories = Constants.AllAssetUploadCategories,
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.consumerConfig,
        ValidationEnums.SharedDataMember.contentIds,
    },
    expectedFailures = {},
    run = function(a1, a2)
        -- Line: 65
        -- upvalues: ValidationEnums (val), Constants (val), ErrorSourceStrings (val)
        -- upvalues: getFFlagUGCValidateVersionedContentIds (val), getFFlagUGCValidateAllowAnimationVersionPins (val)
        -- upvalues: UnpublishedDependencies (val), getFFlagUGCValidateCheckDescendantIdsLoadable (val)
        -- upvalues: ParseContentIds (val), UGCValidationService (val), reportUnloadable (val)
        local err_3, success_3, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
        local v12 = a2.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC
        local v13 = {}
        local contentIds = a2.contentIds
        local v14 = nil
        local v15 = nil
        local v16, v17 = a2, a1

        for i, j in contentIds, v14, v15 do
            v1 = nil
            v2 = nil

            for k, n in j, v1, v2 do
                v5 = v13[n.instance]

                if not v5 then
                    v13[n.instance] = {}
                end

                v5[n.fieldName] = true
            end
        end

        local Descendants = v16.rootInstance:GetDescendants()
        table.insert(Descendants, v16.rootInstance)

        v15 = nil
        local v18 = nil

        for m, i5 in Descendants, v15, v18 do
            v1 = Constants.CONTENT_ID_FIELDS[i5.ClassName]

            if v1 then
                v2 = Constants.CONTENT_ID_REQUIRED_FIELDS[i5.ClassName]
                v3 = v13[i5]
                v5 = nil
                v6 = nil

                for i6, i7 in v1, v5, v6 do
                    v8 = i5[i7]
                    v9 = false

                    if v2 ~= nil then
                        v9 = v2[i7] == true
                    end

                    if v8 == "" then
                        if v9 then
                            if not v12 then
                                v17:fail(
                                    ErrorSourceStrings.Keys.DescendantIdMissing,
                                    {InstanceFullName = i5:GetFullName(), FieldName = i7}
                                )
                            else
                                v10 = Constants.CONTENT_ID_EDITABLE_PROPERTY[i5.ClassName]
                                v11 = v10 and v10[i7]

                                if not (if v11 then
                                    i5[v11].SourceType == Enum.ContentSourceType.Object
                                else
                                    false) then
                                    v17:fail(
                                        ErrorSourceStrings.Keys.DescendantIdMissing,
                                        {InstanceFullName = i5:GetFullName(), FieldName = i7}
                                    )
                                end
                            end
                        end
                    elseif not v3 or not v3[i7] then
                        v17:fail(
                            ErrorSourceStrings.Keys.DescendantIdMalformed,
                            {InstanceFullName = i5:GetFullName(), FieldName = i7}
                        )
                    end
                end

                v4 = Constants.CONTENT_FIELDS_WITHOUT_CONTENTID[i5.ClassName]

                if v4 then
                    v6 = nil
                    v7 = nil

                    for i8, i9 in v4, v6, v7 do
                        v9 = i5[i9]

                        if v9.SourceType == Enum.ContentSourceType.Uri and v9.Uri ~= "" then
                            if not v3 or not v3[i9] then
                                v17:fail(
                                    ErrorSourceStrings.Keys.DescendantIdMalformed,
                                    {InstanceFullName = i5:GetFullName(), FieldName = i9}
                                )
                            end
                        end
                    end
                end
            end
        end

        v14 = v16.consumerConfig.validationEnv == ValidationEnums.ValidationEnv.Backend

        if getFFlagUGCValidateVersionedContentIds() and v14 then
            local err, success, version
            v15 = {}
            local v19 = nil
            local v20 = nil

            for i10, i11 in v16.contentIds, v19, v20 do
                v4 = nil
                v5 = nil

                for i12, i13 in i11, v4, v5 do
                    version = i13.version

                    if version ~= nil then
                        v8 = {
                            InstanceFullName = i13.instance:GetFullName(),
                            FieldName = i13.fieldName,
                            Version = tostring(version),
                            AssetId = i10,
                        }

                        if i13.fieldName ~= "AnimationId" or getFFlagUGCValidateAllowAnimationVersionPins() then
                            v9 = v15[i10]

                            if v9 == nil then
                                success, err = pcall(UnpublishedDependencies.getLatestVersionNumber, i10)

                                if not success then
                                    v17:fetchError((("Failed to read asset %*: %*"):format(i10, err)))
                                end

                                v9 = err
                                v15[i10] = err
                            end

                            if version ~= v9 then
                                v8.LatestVersion = tostring(v9)
                                v17:fail(ErrorSourceStrings.Keys.DescendantIdVersionNotLatest, v8)
                            end
                        else
                            v17:fail(ErrorSourceStrings.Keys.DescendantIdAnimationVersionNotSupported, v8)
                        end
                    end
                end
            end
        end

        if not v14 and not getFFlagUGCValidateCheckDescendantIdsLoadable() then
            return
        end

        if getFFlagUGCValidateVersionedContentIds() then
            local err_2, success_2

            for i16, i17 in ParseContentIds.getDistinctReferences(v16.contentIds) do
                local uri = i17.uri
                success_2, err_2 = pcall(function() -- Line: 26; upvalues: UGCValidationService (upval), uri (val)
                    return UGCValidationService:CanLoadAsset(uri)
                end)

                if not success_2 or not err_2 then
                    reportUnloadable(v17, v14, i17.key, i17.entry)
                end
            end

            return
        end

        for i14, i15 in v16.contentIds do
            local u224 = "rbxassetid://" .. i14
            success_3, err_3 = pcall(function() -- Line: 26; upvalues: UGCValidationService (upval), u224 (val)
                return UGCValidationService:CanLoadAsset(u224)
            end)

            if not success_3 or not err_3 then
                reportUnloadable(v17, v14, i14, i15[1])
            end
        end
    end,
}