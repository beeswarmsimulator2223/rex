-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Ingestion.ingestMessagePage
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
require(Parent.AppChatNetworking)

local buildValidMessages = require(script.Parent.buildValidMessages)
local ingestBatch = require(script.Parent.ingestBatch)
local IngestOperation = require(script.Parent.IngestOperation)

return function(a1, a2)
    -- Line: 21
    -- upvalues: buildValidMessages (val), ingestBatch (val), IngestOperation (val)
    -- types: a1: string, a2: table
    return ingestBatch(a1, buildValidMessages(a1, a2), IngestOperation.Append)
end