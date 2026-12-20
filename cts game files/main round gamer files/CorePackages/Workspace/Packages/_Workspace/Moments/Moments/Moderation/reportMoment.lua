-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Moderation.reportMoment
-- Decompile time: 1.73 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local u15 = Http.Url.APIS_URL .. "content-captures-api/v1/moderate/report"

return function(a1, a2, a3) -- Line: 20; upvalues: HttpClient (val), u15 (val); types: a1: string, a2: string?
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "POST",
            analyticsKey = "moments.report-moment",
            url = u15,
            body = {feedItemId = a1, reportType = a2},
            network = a3,
            decode = function(a1) -- Line: 30
                return {ok = true, reportCode = a1.reportCode}
            end,
        })
    )
end