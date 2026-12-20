-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.Stores.GetCloudClientOfferStore
-- Decompile time: 0.55 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local Parent = CloudClientOffer.Parent
local Signals = require(Parent.Signals)
local createCloudClientOffer = require(CloudClientOffer.createCloudClientOffer)
local getDefaultCloudClientOfferDependencies = (require(CloudClientOffer.getDefaultCloudClientOfferDependencies)).getDefaultCloudClientOfferDependencies

return Signals.createComputed(function()
    -- Line: 9
    -- upvalues: createCloudClientOffer (val), getDefaultCloudClientOfferDependencies (val)
    return createCloudClientOffer(getDefaultCloudClientOfferDependencies())
end)