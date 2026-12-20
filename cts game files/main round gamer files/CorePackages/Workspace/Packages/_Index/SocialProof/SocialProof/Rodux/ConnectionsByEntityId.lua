-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProof.SocialProof.Rodux.ConnectionsByEntityId
-- Decompile time: 2.04 ms

local SocialProof = script:FindFirstAncestor("SocialProof")
local Parent = SocialProof.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local NetworkingSocialProof = require(SocialProof.Networking.NetworkingSocialProof)
local createReducer = Rodux.createReducer
local v1 = {}

v1[NetworkingSocialProof.GetConnectionsByEntityId.Succeeded.name] = function(a1, a2) -- Line: 20; upvalues: Cryo (val)
    local v1 = {}
    local connections = a2.responseBody.connections
    local totalCount = a2.responseBody.totalCount
    local entityId = a2.postBody.entityId
    local entityType = a2.postBody.entityType
    local connectionType = a2.postBody.connectionType

    if not v1[connectionType] then
        v1[connectionType] = {}
    end

    if not v1[connectionType][entityType] then
        v1[connectionType][entityType] = {}
    end

    local v2 = {}

    if connections then
        v2 = Cryo.List.map(
            connections,
            function(a1) -- Line: 38
                return (tostring(a1.id))
            end
        )
    end

    local v3 = v1[connectionType][entityType]
    v3[entityId] = {totalConnections = totalCount, userIds = v2}

    return Cryo.Dictionary.union(a1, v1)
end

return createReducer(
    {},
    v1
)