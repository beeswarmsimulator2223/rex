-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getAppChatCommunitiesVisualConfig
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local GetFFlagUseCommunitiesTranslation = require(Parent.SharedFlags).GetFFlagUseCommunitiesTranslation

return function() -- Line: 13; upvalues: GetFFlagUseCommunitiesTranslation (val)
    local v1 = "CommonUI.Features.Label.sGroups"

    if GetFFlagUseCommunitiesTranslation() then
        v1 = "Feature.SocialTab.Label.Groups"
    end

    return {icon = "icons/menu/groups", iconLarge = "icons/menu/groups_large", label = v1}
end