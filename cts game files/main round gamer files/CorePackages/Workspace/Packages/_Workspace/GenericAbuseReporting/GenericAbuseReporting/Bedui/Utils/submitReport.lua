-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.submitReport
-- Decompile time: 2.34 ms

local v1
local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url
local FFlagAddThumbnailSelectorReport = require(Parent.SharedFlags).FFlagAddThumbnailSelectorReport

return function(a1, a2) -- Line: 9; upvalues: FFlagAddThumbnailSelectorReport (val), HttpService (val), Url (val)
    local v1

    if FFlagAddThumbnailSelectorReport and a2 == nil then
        a2 = {}
    end

    local u84 = {tags = {}}
    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        if typeof(j) ~= "table" then
            j = if not FFlagAddThumbnailSelectorReport then {(tostring(j))} else tostring(j):split(",")
        end

        v1 = {}

        for k, n in j do
            table.insert(
                v1,
                {data = tostring(n)}
            )
        end

        u84.tags[i] = {valueList = v1}
    end

    local success, err = pcall(function() -- Line: 46; upvalues: HttpService (upval), u84 (val)
        return HttpService:JSONEncode(u84)
    end)

    if not success then
        warn("Failed to encode report data")
    end

    return v4(
        Url.APIS_URL .. "abuse-reporting/v2/abuse-report",
        "POST",
        {postBody = err}
    )
end