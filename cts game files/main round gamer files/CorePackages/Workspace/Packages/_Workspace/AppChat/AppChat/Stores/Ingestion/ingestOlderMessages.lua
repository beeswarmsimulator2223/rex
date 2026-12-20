-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Ingestion.ingestOlderMessages
-- Decompile time: 1.35 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
require(Parent.AppChatNetworking)

local buildValidMessages = require(script.Parent.buildValidMessages)
local ingestBatch = require(script.Parent.ingestBatch)
local IngestOperation = require(script.Parent.IngestOperation)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: buildValidMessages (val), ingestBatch (val), IngestOperation (val)
    -- types: a1: string, a2: table, a3: string?
    return ingestBatch(a1, buildValidMessages(a1, a2), IngestOperation.AppendAndAdvanceCursor, a3)
end