-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore
-- Decompile time: 0.29 ms

local HttpStoreTypes = require(script.HttpStoreTypes)
return {
    ["jest.config"] = script["jest.config"],
    createHttpStore = require(script.createHttpStore),
    GetHttpStore = require(script.GetHttpStore),
    HttpResponseStatus = HttpStoreTypes.HttpResponseStatus,
    createMockHttpStore = require(script.createMockHttpStore),
}