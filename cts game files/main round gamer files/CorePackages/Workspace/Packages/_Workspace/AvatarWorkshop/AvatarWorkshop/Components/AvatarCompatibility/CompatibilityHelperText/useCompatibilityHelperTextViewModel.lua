-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.AvatarCompatibility.CompatibilityHelperText.useCompatibilityHelperTextViewModel
-- Decompile time: 1.93 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Localization = require(Parent.Localization)
local AvatarCompatibilityState = require(AvatarWorkshop.Enums.AvatarCompatibilityState)
local useAvatarCompatibility = require(AvatarWorkshop.Hooks.useAvatarCompatibility)
local useViewCompatibilityDetails = require(AvatarWorkshop.Hooks.useViewCompatibilityDetails)

require(script.Parent.CompatibilityHelperTextView)

local useLocalization = Localization.Hooks.useLocalization

return function(a1)
    -- Line: 16
    -- upvalues: useAvatarCompatibility (val), useViewCompatibilityDetails (val), useLocalization (val)
    -- upvalues: AvatarCompatibilityState (val)
    local cannotShowParts
    local v1 = useAvatarCompatibility(a1)
    local v2 = useViewCompatibilityDetails()
    local v3 = useLocalization({
        cannotShowParts = "Feature.AvatarWorkshop.Message.CannotShowAvatarParts",
        mayLookDifferent = "Feature.AvatarWorkshop.Message.AvatarMayLookDifferent",
    })
    local state = v1.state

    if (if state ~= AvatarCompatibilityState.Modified then
        if state ~= AvatarCompatibilityState.Unpredictable then nil else v3.mayLookDifferent
    else
        v3.cannotShowParts)
        == nil then
        return nil
    end

    return {message = cannotShowParts, onViewDetails = v2}
end