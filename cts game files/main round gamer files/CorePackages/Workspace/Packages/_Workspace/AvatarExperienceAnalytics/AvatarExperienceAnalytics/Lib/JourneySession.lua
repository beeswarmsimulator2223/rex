-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Lib.JourneySession
-- Decompile time: 4.34 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local v1 = game:DefineFastInt("AXJourneySessionTimeoutMinutes", 30)
local u18 = {now = os.time}

function u18.getUserId() -- Line: 16; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        return LocalPlayer.UserId
    end

    return 0
end

u18.timeoutSeconds = v1 * 60
local u21 = ""
local u22 = 0
local u23 = 0
local v2 = {
    get = function() -- Line: 28; upvalues: u18 (val), u21 (ref), u22 (ref), u23 (ref), HttpService (val)
        local v1 = u18.now()
        local v2 = u18.getUserId()

        if u21 == "" or v2 ~= u22 or u18.timeoutSeconds < v1 - u23 then
            u21 = HttpService:GenerateGUID(false)
            u22 = v2
        end

        u23 = v1

        return u21
    end,
}

return {
    createJourneySession = function(a1) -- Line: 23; upvalues: HttpService (val); types: a1: table
        local u1 = ""
        local u2 = 0
        local u3 = 0

        return {
            get = function() -- Line: 28; upvalues: a1 (val), u1 (ref), u2 (ref), u3 (ref), HttpService (upval)
                local v1 = a1.now()
                local v2 = a1.getUserId()

                if u1 == "" or v2 ~= u2 or a1.timeoutSeconds < v1 - u3 then
                    u1 = HttpService:GenerateGUID(false)
                    u2 = v2
                end

                u3 = v1

                return u1
            end,
        }
    end,
    get = v2.get,
}