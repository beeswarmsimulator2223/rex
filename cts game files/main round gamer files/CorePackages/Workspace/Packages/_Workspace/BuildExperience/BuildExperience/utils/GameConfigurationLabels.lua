-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.GameConfigurationLabels
-- Decompile time: 8.10 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration.ExperienceGuidelines)
require(Parent.DataHydration.UniverseActivation)

local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local PrivacyType = UniverseConfiguration.PrivacyType
local GAME_CONFIGURATION_AUDIENCE_PUBLIC = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PUBLIC
local GAME_CONFIGURATION_AUDIENCE_FRIENDS_ONLY = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_FRIENDS_ONLY
local GAME_CONFIGURATION_AUDIENCE_PRIVATE = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PRIVATE
local GAME_CONFIGURATION_AUDIENCE_UNKNOWN = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_UNKNOWN
local u26 = {
    [PrivacyType.Public] = GAME_CONFIGURATION_AUDIENCE_PUBLIC,
    [PrivacyType.FriendsOnly] = GAME_CONFIGURATION_AUDIENCE_FRIENDS_ONLY,
    [PrivacyType.Private] = GAME_CONFIGURATION_AUDIENCE_PRIVATE,
}
local u30 = {}
u30[PrivacyType.Public] = PrivacyType.Public
u30[PrivacyType.FriendsOnly] = PrivacyType.FriendsOnly
u30[PrivacyType.Private] = PrivacyType.Private

local function getDescriptorDisplayName(a1) -- Line: 60
    local experienceDescriptorUsages = a1 and a1.experienceDescriptorUsages
    local items = experienceDescriptorUsages and experienceDescriptorUsages.items
    local v1 = items and items[1]
    local descriptorDisplayName = v1 and v1.descriptorDisplayName

    if descriptorDisplayName ~= nil and descriptorDisplayName ~= "" then
        return descriptorDisplayName
    end

    return nil
end

local function getContentRatingText(a1) -- Line: 68
    local ageRecommendationDetails = a1 and a1.ageRecommendationDetails
    local ageRecommendationSummary = ageRecommendationDetails
        and ageRecommendationDetails.ageRecommendationSummary
    local ageRecommendation = ageRecommendationSummary and ageRecommendationSummary.ageRecommendation

    if ageRecommendation == nil then
        return nil
    end

    local displayName = ageRecommendation.displayName

    if displayName == nil or displayName == "" then
        displayName = ageRecommendation.contentMaturity
    end

    if displayName ~= nil and displayName ~= "" then
        local experienceDescriptorUsages = ageRecommendationDetails
            and ageRecommendationDetails.experienceDescriptorUsages
        local items = experienceDescriptorUsages and experienceDescriptorUsages.items
        local v1 = items and items[1]
        local descriptorDisplayName = v1 and v1.descriptorDisplayName
        local v2 = if descriptorDisplayName == nil then
            nil
        else
            if descriptorDisplayName == "" then nil else descriptorDisplayName

        if v2 ~= nil then
            return (("%* - %*"):format(displayName, v2))
        end

        return displayName
    end

    return displayName
end

return {
    AudienceTextByPrivacyType = u26,
    UNKNOWN_AUDIENCE_TEXT = GAME_CONFIGURATION_AUDIENCE_UNKNOWN,
    getAudience = function(a1) -- Line: 36; upvalues: u30 (val), UniverseConfiguration (val); types: a1: table?
        if a1 == nil then
            return nil
        end

        if a1.audiences ~= nil then
            return UniverseConfiguration.getPrivacyTypeForAudiences(a1.audiences)
        end

        local privacyType = a1.privacyType

        if privacyType ~= nil then
            return u30[privacyType]
        end

        return nil
    end,
    getAudienceText = function(a1) -- Line: 51; upvalues: u30 (val), UniverseConfiguration (val), u26 (val); types: a1: table?
        local v1

        if a1 == nil then
            return nil
        end

        if a1 == nil then
            v1 = nil
        elseif a1.audiences ~= nil then
            v1 = UniverseConfiguration.getPrivacyTypeForAudiences(a1.audiences)
        else
            local privacyType = a1.privacyType
            v1 = if privacyType == nil then nil else u30[privacyType]
        end

        if v1 ~= nil then
            return u26[v1]
        end

        return nil
    end,
    getContentRatingText = getContentRatingText,
    getContentMaturityText = function(a1, a2, a3) -- Line: 102; upvalues: getContentRatingText (val); types: a3: boolean
        if a3 then
            local ageRecommendationDetails = a2 and a2.ageRecommendationDetails
            local ageRecommendationSummary = ageRecommendationDetails
                and ageRecommendationDetails.ageRecommendationSummary
            local ageRecommendation = ageRecommendationSummary and ageRecommendationSummary.ageRecommendation
            local displayName = ageRecommendation and ageRecommendation.displayName
            local v1 = if displayName == nil then nil else if displayName == "" then nil else displayName

            if v1 ~= nil then
                local ageRecommendationDetails_2 = a2 and a2.ageRecommendationDetails
                local experienceDescriptorUsages = ageRecommendationDetails_2
                    and ageRecommendationDetails_2.experienceDescriptorUsages
                local v2 = experienceDescriptorUsages and experienceDescriptorUsages[1]
                local descriptorDisplayName = v2 and v2.descriptorDisplayName
                local v3 = if descriptorDisplayName == nil then
                    nil
                else
                    if descriptorDisplayName == "" then nil else descriptorDisplayName

                if v3 ~= nil then
                    return (("%* - %*"):format(v1, v3))
                end

                return v1
            end
        end

        return (getContentRatingText(a1))
    end,
    getProvisionalRatingText = function(a1) -- Line: 86
        local ageRecommendationDetails = a1 and a1.ageRecommendationDetails
        local ageRecommendationSummary = ageRecommendationDetails
            and ageRecommendationDetails.ageRecommendationSummary
        local ageRecommendation = ageRecommendationSummary and ageRecommendationSummary.ageRecommendation
        local displayName = ageRecommendation and ageRecommendation.displayName

        if displayName ~= nil and displayName ~= "" then
            return displayName
        end

        return nil
    end,
    getProvisionalRatingDescriptor = function(a1) -- Line: 94
        local ageRecommendationDetails = a1 and a1.ageRecommendationDetails
        local experienceDescriptorUsages = ageRecommendationDetails
            and ageRecommendationDetails.experienceDescriptorUsages
        local v1 = experienceDescriptorUsages and experienceDescriptorUsages[1]
        local descriptorDisplayName = v1 and v1.descriptorDisplayName

        if descriptorDisplayName ~= nil and descriptorDisplayName ~= "" then
            return descriptorDisplayName
        end

        return nil
    end,
}