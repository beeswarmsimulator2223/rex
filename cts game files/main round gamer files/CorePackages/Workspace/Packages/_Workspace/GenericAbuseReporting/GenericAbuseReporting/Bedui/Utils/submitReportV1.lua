-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.submitReportV1
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local HttpService = game:GetService("HttpService")
local Url = (require(Parent.Http)).Url

return function(a1, a2) -- Line: 10; upvalues: HttpService (val), Url (val)
    local success, err = pcall(function() -- Line: 11; upvalues: HttpService (upval), a2 (val)
        return HttpService:JSONEncode(a2)
    end)

    if not success then
        warn("Failed to encode v1 report body")
    end

    return a1(
        Url.APIS_URL .. "abuse-reporting/v1/abuse-report",
        "POST",
        {postBody = err}
    )
end