-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.contextualMenuContainsAction
-- Decompile time: 1.69 ms

local v1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")

require(ProfilePlatform.Components.CTARow.Types)
require(ProfilePlatform.Common.Enums)

return function(a1, a2) -- Line: 5
    if not a1 then
        return false
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        for k, n in j.items do
            if n.id == v3 then
                return true
            end
        end
    end

    return false
end