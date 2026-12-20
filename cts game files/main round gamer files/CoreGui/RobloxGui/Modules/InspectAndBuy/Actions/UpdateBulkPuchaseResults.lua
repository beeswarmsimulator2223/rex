-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.UpdateBulkPuchaseResults
-- Decompile time: 0.82 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 12
        return {result = a1 or {}}
    end
)