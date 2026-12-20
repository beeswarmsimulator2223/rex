-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.withAnalyticsSessionId
-- Decompile time: 0.91 ms

local HttpService = game:GetService("HttpService")
return function(a1, a2) -- Line: 6; upvalues: HttpService (val); types: a1: string, a2: string?
    if a2 ~= nil and a2 ~= "" then
        local v1 = string.find(a1, "#", 1, true)
        local v2 = if v1 == nil then a1 else string.sub(a1, 1, v1 - 1)
        local v3 = if v1 == nil then "" else string.sub(a1, v1)

        if string.match(v2, "[?&]analyticsSessionId=") ~= nil then
            return a1
        end

        return (("%*%*analyticsSessionId=%*%*"):format(v2, if string.find(v2, "?", 1, true) == nil then "?" else "&", HttpService:UrlEncode(a2), v3))
    end

    return a1
end