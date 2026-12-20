-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProofNetworking.SocialProofNetworking
-- Decompile time: 0.46 ms

local createGetConnectionsByEntityId = require(script.networkRequests.createGetConnectionsByEntityId)
local types = require(script.types)

return {
    config = function(a1) -- Line: 9; upvalues: createGetConnectionsByEntityId (val)
        return {GetConnectionsByEntityId = createGetConnectionsByEntityId(a1)}
    end,
    Types = types,
    ["jest.config"] = script["jest.config"],
}