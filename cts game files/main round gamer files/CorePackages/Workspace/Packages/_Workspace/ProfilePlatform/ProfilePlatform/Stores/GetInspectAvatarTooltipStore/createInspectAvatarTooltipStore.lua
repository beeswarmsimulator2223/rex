-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Stores.GetInspectAvatarTooltipStore.createInspectAvatarTooltipStore
-- Decompile time: 1.60 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local Signals = require(Parent.Signals)
local InspectAvatarTooltipImpressionCache = require(script.Parent.InspectAvatarTooltipImpressionCache)
local u19 = game:DefineFastInt("ProfilePlatformInspectAvatarTooltipMaxImpressions", 3)

return function() -- Line: 17; upvalues: Signals (val), InspectAvatarTooltipImpressionCache (val), u19 (val)
    local v1, u4 = Signals.createSignal(false)
    return {
        getIsOpen = v1,
        tryShow = function() -- Line: 20; upvalues: InspectAvatarTooltipImpressionCache (upval), u19 (upval), u4 (val)
            local v1 = InspectAvatarTooltipImpressionCache.getValue()

            if not (v1 < 0) and not (u19 <= v1) then
                InspectAvatarTooltipImpressionCache.incrementValue()
                u4(true)

                return
            end

            u4(false)
        end,
        hide = function() -- Line: 32; upvalues: u4 (val)
            u4(false)
        end,
        permanentlyDismiss = function() -- Line: 36; upvalues: InspectAvatarTooltipImpressionCache (upval), u4 (val)
            InspectAvatarTooltipImpressionCache.dismissValue()
            u4(false)
        end,
    }
end