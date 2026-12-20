-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useAvatarChangeAcknowledgementPrompt
-- Decompile time: 3.14 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local getTimeoutStatusStore = require(AvatarExperienceCommon.Stores.TimeoutStatusStore.getTimeoutStatusStore)
local showAvatarChangeFeatureRestriction = require(AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction)

return function(a1)
    -- Line: 15
    -- upvalues: getTimeoutStatusStore (val), React (val), showAvatarChangeFeatureRestriction (val)
    -- types: a1: boolean
    local u2 = getTimeoutStatusStore()
    local v1 = {a1, u2}

    React.useEffect(
        function() -- Line: 18; upvalues: a1 (val), u2 (val), showAvatarChangeFeatureRestriction (upval)
            if not a1 then
                return nil
            end

            local u2_2 = false
            ;(u2.fetchStatusAsync()):andThen(function(a1)
                -- Line: 24
                -- upvalues: u2_2 (ref), showAvatarChangeFeatureRestriction (upval)
                if not u2_2 and a1.requiresAcknowledgement then
                    showAvatarChangeFeatureRestriction()
                end
            end)

            return function() -- Line: 30; upvalues: u2_2 (ref)
                u2_2 = true
            end
        end,
        v1
    )
end