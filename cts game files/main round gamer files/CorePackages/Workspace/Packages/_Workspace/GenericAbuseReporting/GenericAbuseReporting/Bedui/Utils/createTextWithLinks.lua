-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.createTextWithLinks
-- Decompile time: 1.18 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

return function(a1, a2) -- Line: 20; types: a1: string, a2: table?
    local v1, v2

    if a2 == nil then
        return a1
    end

    local v3 = a1

    for i in string.gmatch(a1, "{%S+}") do
        v1 = #i - 1
        v2 = string.sub(i, 2, v1)

        if a2[v2] then
            v3 = string.gsub(v3, i, a2[v2].label)
        end
    end

    return v3
end