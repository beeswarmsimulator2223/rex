-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Analytics.setupFireDiag
-- Decompile time: 6.90 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local fireDiagCounter = SocialLuaAnalytics.Analytics.FireEvent.fireDiagCounter
local fireDiag = SocialLuaAnalytics.Analytics.FireEvent.fireDiag
local FFlagUserProfilesLogErrorCodes = require(Parent_2.Flags.FFlagUserProfilesLogErrorCodes)
local DiagCountersList = require(script.Parent.DiagCountersList)

require(script.Parent.EventNames)

return function(a1)
    -- Line: 14
    -- upvalues: FFlagUserProfilesLogErrorCodes (val), fireDiag (val), DiagCountersList (val), fireDiagCounter (val)
    -- types: a1: table
    if FFlagUserProfilesLogErrorCodes then
        local u7 = fireDiag({diagImpl = a1.analytics.Diag, eventList = DiagCountersList})
        return function(a1, a2) -- Line: 23; upvalues: DiagCountersList (upval), u7 (val)
            if DiagCountersList[a1] then
                return u7(a1, a2)
            end

            return a1
        end
    end

    local u14 = fireDiagCounter({diagImpl = a1.analytics.Diag, eventList = DiagCountersList})

    return function(a1) -- Line: 36; upvalues: DiagCountersList (upval), u14 (val)
        if DiagCountersList[a1] then
            return u14(a1)
        end

        return a1
    end
end