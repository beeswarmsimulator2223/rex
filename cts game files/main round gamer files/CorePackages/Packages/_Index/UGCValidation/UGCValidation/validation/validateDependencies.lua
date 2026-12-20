-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateDependencies
-- Decompile time: 6.86 ms

local v1
local Parent = script.Parent.Parent
local RunService = game:GetService("RunService")
local u13 = game:DefineFastFlag("NoStudioOwnershipCheck", false)
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local ParseContentIds = require(Parent.util.ParseContentIds)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local getAssetCreationDetailsRCC = require(Parent.util.getAssetCreationDetailsRCC)

require(Parent.util.Types)

local validateCanLoad = require(Parent.validation.validateCanLoad)
local validateAssetCreator = require(Parent.validation.validateAssetCreator)

local function validateExistance(a1, a2) -- Line: 23; upvalues: validateCanLoad (val)
    for k, v in pairs(a1) do
        if not validateCanLoad(v.instance[v.fieldName], a2) then
            error(string.format("Failed to load children assets (Meshes, Textures, etc.) for '%s'. Make sure the assets exist and try again.", v.instance.Name))
        end
    end
end

local u45 = {
    MODERATION_STATE_REVIEWING = {MODERATION_STATE_REVIEWING = true, Reviewing = true},
    MODERATION_STATE_APPROVED = {MODERATION_STATE_APPROVED = true, Approved = true},
}

local function validateCreatorId(a1, a2, a3, a4, a5, a6) -- Line: 44; upvalues: Analytics (val)
    if a1[tonumber(a2)] then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateDependencies_IsRestrictedUserId, nil, a6)

    return false,
        {
            (("%*.%* ( %* ) is not owned by the current user. You can only validate assets that you or a group you belong to owns."):format(a3:GetFullName(), a4, a5)),
        }
end

local function validateModerationState(a1, a2, a3, a4, a5) -- Line: 62; upvalues: u45 (val), Analytics (val)
    if u45.MODERATION_STATE_REVIEWING[a1] then
        Analytics.reportFailure(Analytics.ErrorType.validateDependencies_IsReviewing, nil, a5)
        error("Failed to load asset {instance:GetFullName()}.{fieldName} ( {id} ) that is still going through the review process. Please, wait for a notification of completion from the review process and try again.")
    end

    if u45.MODERATION_STATE_APPROVED[a1] then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateDependencies_IsNotApproved, nil, a5)

    return false,
        {
            (("%*.%* ( %* ) is not owned by the current user. You can only validate assets that you or a group you belong to owns."):format(a2:GetFullName(), a3, a4)),
        }
end

local function validateModerationRCC(a1, a2, a3)
    -- Line: 91
    -- upvalues: FailureReasonsAccumulator (val), getAssetCreationDetailsRCC (val), validateCreatorId (val)
    -- upvalues: validateModerationState (val)
    if a1 and #a1 ~= 0 then
        local creator, v1, v2
        local v3 = {}

        for i, v in ipairs(a1) do
            v3[(tonumber(v.id))] = true
        end

        local v4 = FailureReasonsAccumulator.new()

        for k, i2 in pairs(a2) do
            v1, v2 = getAssetCreationDetailsRCC(k)

            if not v1 then
                error("Failed to load asset")
            end

            creator = v2.creationContext.creator
            v4:updateReasons((validateCreatorId(v3, if not creator.userId then creator.groupId else creator.userId, i2.instance, i2.fieldName, k, v5)))
            v4:updateReasons((validateModerationState(v2.moderationResult.moderationState, i2.instance, i2.fieldName, k, v5)))
        end

        return v4:getFinalResults()
    end

    return true
end

local function validateAssetCreatorsRCC(a1, a2) -- Line: 136; upvalues: validateAssetCreator (val)
    assert(a2.isServer, "isServer must be true for validateAssetCreatorsRCC")
    return validateAssetCreator(a1, a2)
end

return function(a1, a2, a3)
    -- Line: 149
    -- upvalues: ParseContentIds (val), Constants (val), Analytics (val), validateExistance (val)
    -- upvalues: FailureReasonsAccumulator (val), u13 (val), RunService (val), validateAssetCreatorsRCC (val)
    -- upvalues: validateModerationRCC (val)
    -- types: a1: userdata, a3: table?
    local v1 = tick()
    local isServer = if not a2 then nil else a2.isServer
    local allowEditableInstances = a2.allowEditableInstances
    local restrictedUserIds = if not a2 then nil else a2.restrictedUserIds
    local universeId = if not a2 then nil else a2.universeId
    local skipExistenceCheck = a3 and a3.skipExistenceCheck or false
    local skipOwnershipCheck = a3 and a3.skipOwnershipCheck or false

    if skipExistenceCheck and skipOwnershipCheck then
        return true
    end

    local v2 = {}
    local v3, v4 = ParseContentIds.parseWithErrorCheck(
        {},
        v2,
        a1,
        nil,
        Constants.CONTENT_ID_REQUIRED_FIELDS,
        a2
    )

    if not v3 then
        Analytics.reportFailure(Analytics.ErrorType.validateDependencies_ParseFailure, nil, a2)
        return false, v4
    end

    if isServer and not allowEditableInstances and not skipExistenceCheck then
        validateExistance(v2, a2)
    end

    local v5 = FailureReasonsAccumulator.new()

    if not skipOwnershipCheck then
        if not u13 then
            if isServer then
                if not universeId then
                    v5:updateReasons((validateModerationRCC(restrictedUserIds, v2, a2)))
                else
                    v5:updateReasons((validateAssetCreatorsRCC(v2, a2)))
                end
            end
        elseif u13 and not RunService:IsStudio() and isServer then
            if not universeId then
                v5:updateReasons((validateModerationRCC(restrictedUserIds, v2, a2)))
            else
                v5:updateReasons((validateAssetCreatorsRCC(v2, a2)))
            end
        end
    end

    if a2 then
        Analytics.recordScriptTime(script.Name, v1, a2)
    end

    return v5:getFinalResults()
end