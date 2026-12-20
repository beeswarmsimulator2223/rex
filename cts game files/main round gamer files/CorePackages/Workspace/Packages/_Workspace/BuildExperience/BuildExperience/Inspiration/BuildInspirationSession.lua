-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.BuildInspirationSession
-- Decompile time: 0.98 ms

local HttpService = game:GetService("HttpService")
local u5 = nil

return {
    Get = function(a1) -- Line: 8; upvalues: u5 (ref), HttpService (val)
        if u5 == nil then
            u5 = HttpService:GenerateGUID(false)
        end

        return u5
    end,
    Refresh = function(a1) -- Line: 15; upvalues: HttpService (val), u5 (ref)
        local v1 = HttpService:GenerateGUID(false)
        u5 = v1

        return v1
    end,
}