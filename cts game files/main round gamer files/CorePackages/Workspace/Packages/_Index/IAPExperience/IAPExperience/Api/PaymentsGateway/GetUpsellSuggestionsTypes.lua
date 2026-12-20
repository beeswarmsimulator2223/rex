-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Api.PaymentsGateway.GetUpsellSuggestionsTypes
-- Decompile time: 0.49 ms

require(script.Parent.Parent.Parent.Enums.BadgeType)
require(script.Parent.Parent.Parent.Enums.VirtualItemBadgeType)

local u16 = {PlusPromotion = "plusPromotion"}

return {
    ExperimentVariant = u16,
    normalizeExperimentVariant = function(a1) -- Line: 25; upvalues: u16 (val)
        if a1 == u16.PlusPromotion then
            return "plusPromotion"
        end

        return nil
    end,
}