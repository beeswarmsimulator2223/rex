-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetAvatarPreviewDetails
-- Decompile time: 0.79 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 10
        return {avatarPreviewDetails = a1 or {}}
    end
)