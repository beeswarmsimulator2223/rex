-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TimeToInteractiveTracker.TimeToInteractiveTracker.Utils.hasNavigationCommitted
-- Decompile time: 2.08 ms

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local constants = require(TimeToInteractiveTracker.Milestones.constants)

require(TimeToInteractiveTracker.Stores.types)

return function(a1) -- Line: 9; upvalues: constants (val)
    if a1 ~= nil and a1.milestones ~= nil then
        for i, j in a1.milestones do
            if j.name == constants.NavigationCommitted then
                return true
            end
        end

        return false
    end

    return false
end