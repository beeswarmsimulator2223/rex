-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoverabilityModal.DiscoverabilityModal.Flags.DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist
-- Decompile time: 0.44 ms

game:DefineFastString("DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist", "")
return {
    isWhitelistedUserId = function(a1) -- Line: 9
        for i in string.gmatch(game:GetFastString("DiscoverabilityUpsellNonPrefillDiscoverableUserIdsWhitelist"), "[^,]+") do
            if tostring(a1) == i then
                return true
            end
        end

        return false
    end,
}