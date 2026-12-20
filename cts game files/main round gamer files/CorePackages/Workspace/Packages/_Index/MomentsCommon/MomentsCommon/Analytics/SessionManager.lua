-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.SessionManager
-- Decompile time: 0.62 ms

local HttpService = game:GetService("HttpService")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")

require(MomentsCommon.Analytics.FunnelEventNames)

local u14 = {}

return {
    startSession = function(a1) -- Line: 16; upvalues: HttpService (val), u14 (val)
        local v1 = HttpService:GenerateGUID()
        u14[a1] = v1

        return v1
    end,
    getSessionId = function(a1) -- Line: 22; upvalues: u14 (val)
        return u14[a1]
    end,
    endSession = function(a1) -- Line: 26; upvalues: u14 (val)
        if not u14[a1] then
            return false
        end

        u14[a1] = nil

        return true
    end,
}