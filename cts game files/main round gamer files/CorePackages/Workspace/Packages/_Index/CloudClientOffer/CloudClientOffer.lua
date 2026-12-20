-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer
-- Decompile time: 0.53 ms

require(script.createCloudClientOffer)

local CloudClientServiceAdapter = require(script.CloudClientServiceAdapter)

return {
    ["jest.config"] = script["jest.config"],
    CloudClientOfferSheet = require(script.Components.CloudClientOfferSheet),
    FFlagLuaAppCloudClientOfferSurvivesUnmount = require(script.Flags.FFlagLuaAppCloudClientOfferSurvivesUnmount),
    createCloudClientServiceAdapter = CloudClientServiceAdapter.createCloudClientServiceAdapter,
    getCloudClientServiceAdapter = CloudClientServiceAdapter.getCloudClientServiceAdapter,
    GetCloudClientOfferStore = require(script.Stores.GetCloudClientOfferStore),
    GetCloudClientSessionStore = require(script.Stores.GetCloudClientSessionStore),
    OpenCloudClientOfferSheet = require(script.Thunks.OpenCloudClientOfferSheet),
}