-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionHistory.VersionHistoryUtils
-- Decompile time: 3.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)

require(Parent.RobloxAppLocales)

local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local VersionHistoryConstants = require(script.Parent.VersionHistoryConstants)
local PublishStatus = PlaceVersionHistory.PublishStatus
local SaveType = PlaceVersionHistory.SaveType

local function toNumber(a1) -- Line: 15
    if type(a1) == "number" then
        return a1
    end

    if type(a1) == "string" then
        return (tonumber(a1))
    end

    return nil
end

return {
    formatDate = function(a1, a2) -- Line: 43; types: a1: string, a2: string
        local v1 = DateTime.fromIsoDate(a1)

        if v1 == nil then
            return ""
        end

        return v1:FormatUniversalTime("MMM D", a2)
    end,
    formatVersionNumber = function(a1, a2) -- Line: 32; upvalues: LocalizationStrings (val); types: a1: number
        local VERSION_HISTORY_VERSION_PADDED = if not (a1 < 10) then
            LocalizationStrings.VERSION_HISTORY_VERSION_COMPACT
        else
            LocalizationStrings.VERSION_HISTORY_VERSION_PADDED
        return a2:Format(
            VERSION_HISTORY_VERSION_PADDED,
            {VERSION_NUMBER = a1}
        )
    end,
    getBadgeKind = function(a1) -- Line: 65; upvalues: PublishStatus (val), SaveType (val)
        if a1.publishStatus == PublishStatus.Live then
            return "published"
        end

        if a1.publishStatus == PublishStatus.PreviouslyPublished then
            return "previouslyPublished"
        end

        if a1.parentAssetVersionId ~= nil then
            return "restored"
        end

        if a1.saveType == SaveType.AutoSave then
            return "autosaved"
        end

        return nil
    end,
    getCreatedDateParts = function(a1) -- Line: 51; types: a1: string?
        local v1, v2
        local v3 = false

        if type(a1) == "string" then
            v3 = a1 ~= ""
        end

        assert(v3, "Place version createdTime must not be empty")

        v1, v3, v2 = string.match(a1, "^(%d%d%d%d)%-(%d%d)%-(%d%d)")
        local v4 = if not v3 then nil else tonumber(v3)
        local v5 = if not v2 then nil else tonumber(v2)
        local v6 = false

        if v1 ~= nil then
            v6 = false

            if v4 ~= nil then
                v6 = v5 ~= nil
            end
        end

        assert(v6, (("Place version createdTime must be an ISO date: %*"):format(a1)))

        return v4, v5, v1
    end,
    getVersionNumber = function(a1) -- Line: 25
        local v1
        local version_2 = a1.version
        local v2 = ("Place version must be numeric: %*"):format(a1.version)

        assert((if type(version_2) ~= "number" then if type(version_2) ~= "string" then nil else tonumber(version_2) else version_2) ~= nil, v2)

        return v1
    end,
    shouldShowEntry = function(a1, a2) -- Line: 78; upvalues: VersionHistoryConstants (val); types: a1: string?, a2: boolean
        return not a2 or a1 ~= VersionHistoryConstants.AUTOSAVED_BADGE_TEXT
    end,
}