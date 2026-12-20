-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialLuaAnalytics.SocialLuaAnalytics.Telemetry.formatEventStreamFields
-- Decompile time: 1.80 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("SocialLuaAnalytics")).Parent
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 6; upvalues: Cryo (val), HttpService (val)
    return Cryo.Dictionary.map(
        a1,
        function(a1, a2) -- Line: 7; upvalues: HttpService (upval)
            if type(a1) ~= "table" then
                return (tostring(a1)), a2
            end

            local success, err = pcall(function() -- Line: 9; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONEncode(a1)
            end)

            if success then
                return err, a2
            end

            return "", a2
        end
    )
end