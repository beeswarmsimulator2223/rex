-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.RoCaptcha.RoCaptchaUtils
-- Decompile time: 1.86 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent.Parent.Parent
local FFlagRoCaptchaReturnToServerInstance = require(Parent_3.Common.Flags.FFlagRoCaptchaReturnToServerInstance)

return {
    isUniverseAllowed = function(a1, a2) -- Line: 16; types: a1: string, a2: number
        local v1 = tostring(a2)

        for i in string.gmatch(a1, "[^,]+") do
            if string.match(i, "^%s*(.-)%s*$") == v1 then
                return true
            end
        end

        return false
    end,
    parseLaunchData = function(a1) -- Line: 26; upvalues: HttpService (val), FFlagRoCaptchaReturnToServerInstance (val)
        if type(a1) == "string" and a1 ~= "" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

            if success and type(err) == "table" then
                local challengeId = err.challengeId
                local v1 = tonumber(err.desiredPlaceId)

                if type(challengeId) == "string" and challengeId ~= "" then
                    if v1 and not (v1 <= 0) and v1 % 1 == 0 then
                        local serverInstanceId = nil

                        if FFlagRoCaptchaReturnToServerInstance then
                            serverInstanceId = err.serverInstanceId

                            if type(serverInstanceId) ~= "string"
                                or not string.match(serverInstanceId, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
                                serverInstanceId = nil
                            end
                        end

                        return {
                            challengeId = challengeId,
                            desiredPlaceId = v1,
                            serverInstanceId = serverInstanceId,
                        }
                    end

                    return nil
                end

                return nil
            end

            return nil
        end

        return nil
    end,
}