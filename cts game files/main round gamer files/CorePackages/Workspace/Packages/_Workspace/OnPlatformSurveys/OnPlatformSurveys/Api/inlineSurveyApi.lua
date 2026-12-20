-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Api.inlineSurveyApi
-- Decompile time: 1.77 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url

require(OnPlatformSurveys.Types.InlineSurveyTypes)

return {
    fetchInlineSurvey = function(a1, a2) -- Line: 43; upvalues: Url (val), HttpService (val)
        return (a1(string.format("%s%s?eventType=%s&surveyType=inline", Url.APIS_URL, "v1/survey", HttpService:UrlEncode(a2)), "GET")):andThen(function(a1)
            -- Line: 50
            return a1.responseBody
        end)
    end,
    submitSurveyResponse = function(a1, a2) -- Line: 81; upvalues: Url (val), HttpService (val)
        return (a1(
            Url.APIS_URL .. "v1/survey/response",
            "POST",
            {postBody = HttpService:JSONEncode(a2)}
        )):andThen(function(a1) -- Line: 84
            return a1.responseBody
        end)
    end,
}