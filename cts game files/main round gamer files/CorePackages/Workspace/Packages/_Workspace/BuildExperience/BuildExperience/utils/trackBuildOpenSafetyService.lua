-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.trackBuildOpenSafetyService
-- Decompile time: 1.30 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local buildUIVisibility = require(BuildExperience.utils.buildUIVisibility)

return function(a1) -- Line: 7; upvalues: React (val), buildUIVisibility (val); types: a1: boolean
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 8; upvalues: a1 (val), buildUIVisibility (upval)
            if not a1 then
                return nil
            end

            buildUIVisibility.acquire()

            return function() -- Line: 14; upvalues: buildUIVisibility (upval)
                buildUIVisibility.release()
            end
        end,
        v1
    )
end