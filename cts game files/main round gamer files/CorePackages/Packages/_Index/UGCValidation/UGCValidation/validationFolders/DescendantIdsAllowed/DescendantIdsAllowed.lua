-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.DescendantIdsAllowed.DescendantIdsAllowed
-- Decompile time: 12.58 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local RunService = game:GetService("RunService")
local canPublishAssets = require(Parent.util.canPublishAssets)
local getAssetCreationDetails = require(Parent.util.getAssetCreationDetails)
local getAssetCreationDetailsRCC = require(Parent.util.getAssetCreationDetailsRCC)
local getFFlagUGCValidateForwardIECRestrictedUserIds = require(Parent.flags.getFFlagUGCValidateForwardIECRestrictedUserIds)
local getFFlagUGCValidateBackendInExperienceViaCanPublish = require(Parent.flags.getFFlagUGCValidateBackendInExperienceViaCanPublish)
local getFFlagUGCValidateMakeupCategoryParity = require(Parent.flags.getFFlagUGCValidateMakeupCategoryParity)
local getFFlagUGCValidateRejectUnsupportedCreatorTypes = require(Parent.flags.getFFlagUGCValidateRejectUnsupportedCreatorTypes)
local u52 = {MODERATION_STATE_REVIEWING = true, Reviewing = true}
local u55 = {MODERATION_STATE_APPROVED = true, Approved = true}

local function validateConfiguredCreators(a1, a2) -- Line: 24; upvalues: ErrorSourceStrings (val)
    for i, j in a2 do
        if j.creatorType == "Experience" then
            a1:fail(
                ErrorSourceStrings.Keys.ExperienceCreatorNotSupported,
                {CreatorType = j.creatorType, CreatorId = j.id}
            )
            return false
        end

        if j.creatorType ~= "User" and j.creatorType ~= "Group" then
            a1:fail(
                ErrorSourceStrings.Keys.UnsupportedCreatorType,
                {CreatorType = j.creatorType, CreatorId = j.id}
            )
            return false
        end
    end

    return true
end

local function collectContentIdsArray(a1) -- Line: 47
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, i)
    end

    return v1
end

local function runStudio(a1, a2, a3)
    -- Line: 55
    -- upvalues: getAssetCreationDetails (val), ErrorSourceStrings (val), Constants (val)
    -- types: a2: userdata
    local v1 = {}

    for i, j in a3 do
        table.insert(v1, i)
    end

    if #v1 == 0 then
        return
    end

    local v2, v3 = getAssetCreationDetails(v1)

    if v2 and #v3 == #v1 then
        local DescendantIdNotApproved, v4, v5, v6, v7
        local v8 = nil
        local v9 = nil

        for k, n in v3, v8, v9 do
            v4 = true

            if n.status ~= Constants.ASSET_STATUS.UNKNOWN then
                v4 = true

                if n.status ~= Constants.ASSET_STATUS.REVIEW_PENDING then
                    v4 = n.status == Constants.ASSET_STATUS.MODERATED
                end
            end

            if v4 then
                v5 = tostring(n.assetId)
                v6 = v10[v5]
                v7 = if not v6 then
                    v5
                else
                    string.format("%s.%s ( %s )", v6[1].instance:GetFullName(), v6[1].fieldName, v5)
                DescendantIdNotApproved = ErrorSourceStrings.Keys.DescendantIdNotApproved

                v11:fail(
                    DescendantIdNotApproved,
                    {ModerationMessages = v7}
                )
            end
        end

        return
    end

    a1:fail(
        ErrorSourceStrings.Keys.DescendantIdFetchFailed,
        {InstanceFullName = a2:GetFullName()}
    )
end

local function buildOwnerLookup(a1) -- Line: 93
    local v1 = {}

    for i, j in a1 do
        v1[(tonumber(j.id))] = true
    end

    return v1
end

local function buildTypedCreatorLookup(a1) -- Line: 101
    local v1
    local v2 = {User = {}, Group = {}}

    for i, j in a1 do
        v1 = v2[j.creatorType]
        v1[(tonumber(j.id))] = true
    end

    return v2
end

local function runBackend(a1, a2, a3)
    -- Line: 112
    -- upvalues: getFFlagUGCValidateRejectUnsupportedCreatorTypes (val), validateConfiguredCreators (val)
    -- upvalues: buildTypedCreatorLookup (val), getAssetCreationDetailsRCC (val), ErrorSourceStrings (val), u52 (val)
    -- upvalues: u55 (val)
    local restrictedUserIds = a3.restrictedUserIds

    if restrictedUserIds and #restrictedUserIds ~= 0 then
        local creator, moderationState, userId_2, v1, v2, v3, v4
        local v5 = getFFlagUGCValidateRejectUnsupportedCreatorTypes()
        local v6 = {}

        if v5 then
            if not validateConfiguredCreators(a1, restrictedUserIds) then
                return
            end

            v6 = buildTypedCreatorLookup(restrictedUserIds)
        end

        local v7 = {}

        for i, j in restrictedUserIds do
            v7[(tonumber(j.id))] = true
        end

        local v8 = nil
        local v9 = nil
        local v10 = a1

        for k, n in a2, v8, v9 do
            v1 = n[1]
            v2, v3 = getAssetCreationDetailsRCC(k)

            if not v2 then
                v10:forceError("Failed to load asset")
            end

            creator = v3.creationContext.creator
            v4 = true

            if v5 then
                v4 = if creator.userId ~= nil then
                    v6.User[tonumber(creator.userId)] == true
                else
                    if creator.groupId == nil then
                        false
                    else
                        v6.Group[tonumber(creator.groupId)] == true
            end

            userId_2 = if not creator.userId then creator.groupId else creator.userId

            if not v7[tonumber(userId_2)] or not v4 then
                v10:fail(
                    ErrorSourceStrings.Keys.DescendantIdNotOwned,
                    {
                        AssetId = k,
                        InstanceFullName = v1.instance:GetFullName(),
                        FieldName = v1.fieldName,
                    }
                )
            end

            moderationState = v3.moderationResult.moderationState

            if u52[moderationState] then
                v10:forceError("Failed to load asset " .. (v1.instance:GetFullName()) .. "." .. v1.fieldName .. " ( " .. k .. " ) that is still going through the review process. Please, wait for a notification of completion from the review process and try again.")
            end

            if not u55[moderationState] then
                v10:fail(
                    ErrorSourceStrings.Keys.DescendantIdNotApproved,
                    {
                        ModerationMessages = string.format("%s.%s ( %s )", v1.instance:GetFullName(), v1.fieldName, k),
                    }
                )
            end
        end
    end
end

local function runCanPublishOwnershipCheck(a1, a2, a3, a4)
    -- Line: 188
    -- upvalues: getFFlagUGCValidateRejectUnsupportedCreatorTypes (val), validateConfiguredCreators (val)
    -- upvalues: getFFlagUGCValidateBackendInExperienceViaCanPublish (val)
    -- upvalues: getFFlagUGCValidateForwardIECRestrictedUserIds (val), RunService (val), canPublishAssets (val)
    -- upvalues: ErrorSourceStrings (val)
    -- types: a2: userdata
    if getFFlagUGCValidateRejectUnsupportedCreatorTypes() then
        local restrictedUserIds = a4.restrictedUserIds or {}

        if not validateConfiguredCreators(a1, restrictedUserIds) then
            return
        end
    end

    local v1 = getFFlagUGCValidateBackendInExperienceViaCanPublish()

    if v1 then
        v1 = false

        if a4.token == nil then
            v1 = a4.universeId ~= nil
        end
    end

    if not a4.token and not v1 then
        return
    end

    if getFFlagUGCValidateForwardIECRestrictedUserIds() and RunService:IsStudio() then
        return
    end

    local v2 = canPublishAssets(
        a3,
        if getFFlagUGCValidateForwardIECRestrictedUserIds() then
            a4.restrictedUserIds or {}
        else
            v1 and a4.restrictedUserIds or {},
        a4.token,
        a4.universeId,
        true
    )

    if v2.status == "tooManyAssets" then
        a1:fail(
            ErrorSourceStrings.Keys.DescendantIdsTooMany,
            {InstanceFullName = a2:GetFullName()}
        )
        return
    end

    if v2.status == "loadFailed" then
        a1:fail(
            ErrorSourceStrings.Keys.DescendantIdFetchFailed,
            {InstanceFullName = a2:GetFullName()}
        )
        return
    end

    local verdicts = v2.verdicts

    if not verdicts then
        return
    end

    for i, j in verdicts do
        if not j.allowed then
            a1:fail(
                ErrorSourceStrings.Keys.DescendantIdNotOwned,
                {
                    AssetId = j.assetId,
                    InstanceFullName = j.entry.instance:GetFullName(),
                    FieldName = j.entry.fieldName,
                }
            )
        end
    end
end

local v1 = {}
local AllAssetUploadCategories = if not getFFlagUGCValidateMakeupCategoryParity() then
    Constants.AllAssetUploadCategoriesIncludingMakeup
else
    Constants.AllAssetUploadCategories
v1.categories = AllAssetUploadCategories
v1.requiredData = {
    ValidationEnums.SharedDataMember.rootInstance,
    ValidationEnums.SharedDataMember.consumerConfig,
    ValidationEnums.SharedDataMember.contentIds,
}
v1.expectedFailures = {}

function v1.run(a1, a2)
    -- Line: 264
    -- upvalues: ValidationEnums (val), runStudio (val), getFFlagUGCValidateBackendInExperienceViaCanPublish (val)
    -- upvalues: runCanPublishOwnershipCheck (val), runBackend (val)
    local consumerConfig = a2.consumerConfig

    if consumerConfig.source == "AutoSetup" then
        return
    end

    local rootInstance = a2.rootInstance
    local contentIds = a2.contentIds
    local validationEnv = consumerConfig.validationEnv

    if validationEnv == ValidationEnums.ValidationEnv.Studio then
        runStudio(a1, rootInstance, contentIds)
        return
    end

    if validationEnv ~= ValidationEnums.ValidationEnv.Backend then
        if validationEnv == ValidationEnums.ValidationEnv.IEC then
            runCanPublishOwnershipCheck(a1, rootInstance, contentIds, consumerConfig.iecConfigs)
        end

        return
    end

    local backendConfigs = consumerConfig.backendConfigs

    if getFFlagUGCValidateBackendInExperienceViaCanPublish() and backendConfigs.universeId then
        runCanPublishOwnershipCheck(
            a1,
            rootInstance,
            contentIds,
            {
                universeId = backendConfigs.universeId,
                restrictedUserIds = backendConfigs.restrictedUserIds,
            }
        )
        return
    end

    runBackend(a1, contentIds, backendConfigs)
end

return v1