-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Moderation.reportEdpVideo
-- Decompile time: 1.80 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local u15 = Http.Url.APIS_URL .. "post-moderation-api/v1/moderate/report-video"

return function(a1, a2) -- Line: 26; upvalues: HttpClient (val), u15 (val); types: a1: table
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "POST",
            analyticsKey = "moments.report-video",
            url = u15,
            body = {
                feedItemId = a1.data.targetIdStr,
                category = a1.data.category,
                comment = a1.data.comment,
            },
            network = a2,
            decode = function(a1) -- Line: 37
                return {
                    ok = true,
                    reportCode = if type(a1) ~= "table" then nil else a1.reportCode,
                }
            end,
        })
    )
end