-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useCurrentlyPlayingSectionHeight
-- Decompile time: 1.43 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FFlagJoinabilityCTAContextCopy = (require(Parent.SharedFlags)).FFlagJoinabilityCTAContextCopy

return function(a1) -- Line: 10; upvalues: useTokens (val), FFlagJoinabilityCTAContextCopy (val)
    local v1 = useTokens()

    if a1 ~= nil and a1.universeId ~= nil then
        local v2 = v1.Size.Size_1000 + 2 * v1.Padding.Large

        if FFlagJoinabilityCTAContextCopy then
            local joinability = a1.joinability

            if joinability == "Joinable" or joinability == "NotJoinable" then
                v2 = v2 + (v1.Typography.BodyMedium.FontSize + v1.Gap.XSmall)
            end
        end

        return v2
    end

    return 0
end