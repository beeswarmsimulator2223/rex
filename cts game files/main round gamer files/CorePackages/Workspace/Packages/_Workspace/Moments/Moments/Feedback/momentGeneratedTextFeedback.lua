-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Feedback.momentGeneratedTextFeedback
-- Decompile time: 0.92 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local u15 = Http.Url.APIS_URL .. "content-captures-api/v1/moment-generated-text-feedback"

return function(a1, a2, a3) -- Line: 22; upvalues: HttpClient (val), u15 (val); types: a1: string, a2: string
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "POST",
            analyticsKey = "moments.moment-generated-text-feedback",
            url = u15,
            body = {generationToken = a1, reason = a2},
            network = a3,
            decode = function(a1) -- Line: 32
                return {ok = true}
            end,
        })
    )
end