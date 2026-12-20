-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.showAvatarChangeFeatureRestriction
-- Decompile time: 1.70 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
local showFeatureRestriction = require(Parent.UniversalFeatureRestrictions.showFeatureRestriction)
local getTimeoutStatusStore = require(AvatarExperienceCommon.Stores.TimeoutStatusStore.getTimeoutStatusStore)
local FFlagAXTimeoutAcknowledgementGating = require(Parent.AvatarExperienceFlags).FFlagAXTimeoutAcknowledgementGating

return function()
    -- Line: 15
    -- upvalues: FFlagAXTimeoutAcknowledgementGating (val), showFeatureRestriction (val), AbuseVector (val)
    -- upvalues: getTimeoutStatusStore (val)
    if FFlagAXTimeoutAcknowledgementGating then
        task.spawn(function()
            -- Line: 19
            -- upvalues: showFeatureRestriction (upval), AbuseVector (upval), getTimeoutStatusStore (upval)
            showFeatureRestriction(
                AbuseVector.AvatarChange,
                {
                    onAcknowledgementSuccess = function() -- Line: 21; upvalues: getTimeoutStatusStore (upval)
                        local v1 = getTimeoutStatusStore(false)

                        if not v1.clearStatusIfServed() then
                            v1.refreshStatus()
                        end
                    end,
                }
            )
        end)
        return
    end

    showFeatureRestriction(AbuseVector.AvatarChange)
end