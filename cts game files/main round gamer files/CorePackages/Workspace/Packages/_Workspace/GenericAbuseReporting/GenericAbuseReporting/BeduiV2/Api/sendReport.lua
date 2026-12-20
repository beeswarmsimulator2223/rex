-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Api.sendReport
-- Decompile time: 1.46 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local FFlagAbuseReportImproveErrorEvents = require(GenericAbuseReporting.Flags.FFlagAbuseReportImproveErrorEvents)

return function(a1, a2, a3)
    -- Line: 13
    -- upvalues: HttpService (val), FFlagAbuseReportImproveErrorEvents (val), Promise (val), Url (val)
    -- types: a2: string
    local success, err = pcall(function() -- Line: 14; upvalues: HttpService (upval), a3 (val)
        return HttpService:JSONEncode(a3)
    end)

    if not success then
        warn("Failed to encode v1 report body")

        if FFlagAbuseReportImproveErrorEvents then
            return Promise.reject("Failed to encode v1 report body")
        end
    end

    return a1(
        Url.APIS_URL .. a2,
        "POST",
        {postBody = err}
    )
end