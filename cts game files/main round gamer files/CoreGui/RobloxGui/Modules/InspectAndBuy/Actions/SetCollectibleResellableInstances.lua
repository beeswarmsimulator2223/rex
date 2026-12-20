-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetCollectibleResellableInstances
-- Decompile time: 0.77 ms

local CorePackages = game:GetService("CorePackages")
require(script.Parent.Parent.Models.CollectibleInstance)

return require(CorePackages.Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 8; types: a1: string?, a2: table
        return {collectibleItemId = a1, collectibleItemInstances = a2}
    end
)