-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.DescendantIdsPublished.DescendantIdsPublished
-- Decompile time: 2.00 ms

local Parent = script.Parent.Parent.Parent
local Constants = require(Parent.Constants)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local ParseContentIds = require(Parent.util.ParseContentIds)

require(Parent.util.Types)

local UnpublishedDependencies = require(Parent.util.UnpublishedDependencies)
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local getFFlagUGCValidateDescendantIdsPublished = require(Parent.flags.getFFlagUGCValidateDescendantIdsPublished)
local getFFlagUGCValidateDescendantIdsPublishedShadow = require(Parent.flags.getFFlagUGCValidateDescendantIdsPublishedShadow)
local u35 = {AnimationId = true, TexturePack = true, HSRAssetId = true}
local u36 = {MODERATION_STATE_REJECTED = true, Rejected = true}

return {
    categories = Constants.AllUploadCategories,
    requiredData = {
        ValidationEnums.SharedDataMember.consumerConfig,
        ValidationEnums.SharedDataMember.contentIds,
    },
    fflag = getFFlagUGCValidateDescendantIdsPublished,
    shadowFlag = getFFlagUGCValidateDescendantIdsPublishedShadow,
    run = function(a1, a2)
        -- Line: 35
        -- upvalues: ValidationEnums (val), ParseContentIds (val), u35 (val), UnpublishedDependencies (val), u36 (val)
        -- upvalues: ErrorSourceStrings (val)
        local FullName, entry, err, moderationState, success

        if a2.consumerConfig.validationEnv ~= ValidationEnums.ValidationEnv.Backend then
            return
        end

        local v1 = a1

        for i, j in ParseContentIds.getDistinctReferences(a2.contentIds) do
            entry = j.entry

            if not u35[entry.fieldName] then
                success, err = pcall(UnpublishedDependencies.getVersion, j.assetId, entry.version)

                if not success then
                    v1:fetchError((("Failed to read asset %*: %*"):format(j.key, err)))
                end

                if not err.published then
                    FullName = entry.instance:GetFullName()
                    moderationState = if not err.moderationResult then
                        nil
                    else
                        err.moderationResult.moderationState

                    if moderationState == nil or not u36[moderationState] then
                        v1:fail(
                            ErrorSourceStrings.Keys.DescendantIdNotPublished,
                            {
                                AssetId = j.key,
                                InstanceFullName = FullName,
                                FieldName = entry.fieldName,
                            },
                            entry.instance
                        )
                    else
                        v1:fail(
                            ErrorSourceStrings.Keys.DescendantIdNotApproved,
                            {
                                ModerationMessages = ("%*.%* ( %* )"):format(FullName, entry.fieldName, j.key),
                            },
                            entry.instance
                        )
                    end
                end
            end
        end
    end,
}