-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore
-- Decompile time: 0.53 ms

require(script.Parent.InternalHttpStore)
require(script.Types)

return {
    ["jest.config"] = script["jest.config"],
    Instance = require(script.HttpStore),
    createMockInstance = require(script.createMockInstance),
    isHttpStoreFetchCancelled = require(script.isHttpStoreFetchCancelled),
}