-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InternalHttpStore.InternalHttpStore.HttpStoreTypes
-- Decompile time: 0.47 ms

local Parent = script.Parent.Parent
require(Parent.Signals)
require(Parent.HttpSignals)

return {
    HttpResponseStatus = table.freeze({NotStarted = "NotStarted", Fetching = "Fetching", Success = "Success", Failed = "Failed"}),
}