-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.ConfigurationActionTelemetry
-- Decompile time: 3.64 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function getEventParameters(a1, a2, a3) -- Line: 91; types: a1: string, a2: string?, a3: table?
    local v1 = {action = a1}
    v1.context = if a2 == nil then "unknown" else a2
    v1.isInExperience = if game.GameId ~= 0 then "true" else "false"

    if a3 ~= nil then
        for i, j in a3 do
            v1[i] = j
        end
    end

    return v1
end

return {
    Action = {
        AcceptSuggestedRating = "accept_suggested_rating",
        ArchiveGame = "archive_game",
        AudienceChange = "audience_change",
        ExperienceDetailsSave = "experience_details_save",
        Publish = "publish",
        Share = "share",
        UpdateRating = "update_rating",
        VersionDetailsSave = "version_details_save",
    },
    Context = {
        AudienceBanner = "audience_banner",
        GamesList = "games_list",
        PublishFooter = "publish_footer",
        PublishSnackbar = "publish_snackbar",
        Settings = "settings",
        SuggestedRatingCard = "suggested_rating_card",
    },
    FailureReason = {
        AccountTooNew = "account_too_new",
        AudienceNotPublic = "audience_not_public",
        ContentUnrated = "content_unrated",
        Forbidden = "forbidden",
        RatingRequired = "rating_required",
        RequestFailed = "request_failed",
        Stale = "stale",
    },
    Stage = {
        RefreshEligibility = "refresh_eligibility",
        RefreshSummary = "refresh_summary",
        SaveAndPublish = "save_and_publish",
        SetAudience = "set_audience",
    },
    getChangedFields = function(a1, a2) -- Line: 148; types: a1: boolean, a2: boolean
        if a1 and a2 then
            return "title,description"
        end

        if a1 then
            return "title"
        end

        return "description"
    end,
    getIsInExperience = function() -- Line: 87
        if game.GameId == 0 then
            return "false"
        end

        return "true"
    end,
    sendClick = function(a1, a2, a3, a4)
        -- Line: 105
        -- upvalues: sendBuildExperienceEvent (val)
        -- types: a1: string, a3: string?, a4: table?
        local v1 = {action = a1}
        v1.context = if a3 == nil then "unknown" else a3
        v1.isInExperience = if game.GameId ~= 0 then "true" else "false"

        if a4 ~= nil then
            for i, j in a4 do
                v1[i] = j
            end
        end

        sendBuildExperienceEvent("CONFIGURATION_ACTION_CLICK", a2, v1)
    end,
    sendSuccess = function(a1, a2, a3, a4)
        -- Line: 109
        -- upvalues: sendBuildExperienceEvent (val)
        -- types: a1: string, a3: string?, a4: table?
        local v1 = {action = a1}
        v1.context = if a3 == nil then "unknown" else a3
        v1.isInExperience = if game.GameId ~= 0 then "true" else "false"

        if a4 ~= nil then
            for i, j in a4 do
                v1[i] = j
            end
        end

        sendBuildExperienceEvent("CONFIGURATION_ACTION_SUCCESS", a2, v1)
    end,
    sendFailure = function(a1, a2, a3, a4, a5)
        -- Line: 117
        -- upvalues: sendBuildExperienceEvent (val)
        -- types: a1: string, a3: table, a4: string?, a5: table?
        local v1 = {action = a1}
        v1.context = if a4 == nil then "unknown" else a4
        v1.isInExperience = if game.GameId ~= 0 then "true" else "false"

        if a5 ~= nil then
            for i, j in a5 do
                v1[i] = j
            end
        end

        v1.reason = a3.reason
        local stage = a3.stage

        if stage ~= nil then
            v1.stage = stage
        end

        local error_2 = if type(a3.error) ~= "table" then nil else a3.error
        local v2 = if error_2 == nil then nil else tonumber(error_2.responseCode)
        local response_2 = if error_2 == nil then
            nil
        else
            if type(error_2.response) ~= "table" then nil else error_2.response
        local v3 = if response_2 == nil then nil else tonumber(response_2.statusCode)

        if v2 ~= nil then
            v1.errorCode = tostring(v2)
        end

        if v3 ~= nil then
            v1.httpStatus = tostring(v3)
        end

        sendBuildExperienceEvent("CONFIGURATION_ACTION_FAILURE", a2, v1)
    end,
}