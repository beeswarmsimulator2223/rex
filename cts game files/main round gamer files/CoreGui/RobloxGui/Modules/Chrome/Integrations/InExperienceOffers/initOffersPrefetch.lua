-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceOffers.initOffersPrefetch
-- Decompile time: 0.60 ms

local CorePackages = game:GetService("CorePackages")
task.spawn(function() -- Line: 8; upvalues: CorePackages (val)
    require(CorePackages.Workspace.Packages.InExperienceOffers.prefetchOffersOnGameJoin)()
end)

return true