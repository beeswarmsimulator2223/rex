-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useIsUserInExperience
-- Decompile time: 2.92 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local React = require(Parent.React)

return function(a1) -- Line: 10; upvalues: React (val), ExperienceService (val); types: a1: boolean?
    local v1, u5 = React.useState(a1 or false)
    React.useEffect(
        function() -- Line: 12; upvalues: ExperienceService (upval), u5 (val)
            local u0 = {}
            local v1 = ExperienceService:RegisterForExperienceJoin(function() -- Line: 14; upvalues: u5 (upval)
                u5(true)
            end)
            local v2 = ExperienceService
            u0[1] = v1
            u0[2] = v2:RegisterForExperienceLeave(function() -- Line: 17; upvalues: u5 (upval)
                u5(false)
            end)

            return function() -- Line: 22; upvalues: u0 (val)
                for i, j in u0 do
                    if j and j.Disconnect then
                        j:Disconnect()
                    end
                end
            end
        end,
        {}
    )

    return v1
end