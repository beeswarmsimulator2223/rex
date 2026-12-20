-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ShareLinksNetworking.ShareLinksNetworking
-- Decompile time: 0.29 ms

local createRequestThunks = require(script.createRequestThunks)
local networkingShareLinkTypes = require(script.networkingShareLinkTypes)

return {
    ["jest.config"] = script["jest.config"],
    config = createRequestThunks,
    networkingShareLinkTypes = networkingShareLinkTypes,
}