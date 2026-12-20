-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.parseMomentsLimitError
-- Decompile time: 1.58 ms

local HttpService = game:GetService("HttpService")
local DataHydration = script:FindFirstAncestor("DataHydration")

require(DataHydration.Moments.MomentsStoreTypes)

return function(a1) -- Line: 16; upvalues: HttpService (val)
    local errorMessage

    if type(if type(a1) ~= "table" then nil else a1.errorMessage) ~= "string" then
        return nil
    end

    local v1 = string.find(errorMessage, "{", 1, true)

    if v1 == nil then
        return nil
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, (string.sub(errorMessage, v1)))

    if success and type(err) == "table" then
        local limitSeconds = err.limitSeconds

        if err.errorCode == "MomentsDailyLimitReached" and type(limitSeconds) == "number" then
            return {
                limitSeconds = limitSeconds,
                resetsAt = if type(err.resetsAt) ~= "string" then nil else err.resetsAt,
            }
        end

        return nil
    end

    return nil
end