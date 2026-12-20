-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.getDefaultCloudClientOfferDependencies
-- Decompile time: 0.91 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local CloudClientServiceAdapter = require(CloudClientOffer.CloudClientServiceAdapter)
local CloudClientExperiment = require(CloudClientOffer.CloudClientExperiment)

require(CloudClientOffer.createCloudClientOffer)

local GetCloudClientSessionStore = require(CloudClientOffer.Stores.GetCloudClientSessionStore)
local FStringLuaAppCloudClientPlayButtonIxpLayer = require(CloudClientOffer.Flags.FStringLuaAppCloudClientPlayButtonIxpLayer)
local u22 = {{kind = "RobloxReality"}, {kind = "CloudPlay"}}

return {
    getDefaultCloudClientOfferDependencies = function()
        -- Line: 16
        -- upvalues: CloudClientServiceAdapter (val), CloudClientExperiment (val)
        -- upvalues: FStringLuaAppCloudClientPlayButtonIxpLayer (val), GetCloudClientSessionStore (val), u22 (val)
        return {
            service = CloudClientServiceAdapter.getCloudClientServiceAdapter(),
            experiment = CloudClientExperiment(game:GetService("IXPService"), FStringLuaAppCloudClientPlayButtonIxpLayer),
            session = GetCloudClientSessionStore(false),
            candidates = u22,
        }
    end,
    OFFER_CANDIDATES = u22,
}