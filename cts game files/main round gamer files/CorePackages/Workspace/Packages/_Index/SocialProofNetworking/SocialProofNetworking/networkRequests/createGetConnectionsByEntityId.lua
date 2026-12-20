-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialProofNetworking.SocialProofNetworking.networkRequests.createGetConnectionsByEntityId
-- Decompile time: 1.68 ms

local SocialProofNetworking = script:FindFirstAncestor("SocialProofNetworking")
local SOCIAL_PROOF_URL = require(SocialProofNetworking.SOCIAL_PROOF_URL)

require(SocialProofNetworking.types)

return function(a1) -- Line: 17; upvalues: SOCIAL_PROOF_URL (val); types: a1: table
    return a1.roduxNetworking.POST(
        "GetConnectionsByEntityId",
        function(a1, a2) -- Line: 22; upvalues: SOCIAL_PROOF_URL (upval); types: a2: table
            return ((((((a1(SOCIAL_PROOF_URL):path("social-proof-api")):path("v1")):path("social-proof")):path("entity")):path("connections")):body({
                entityId = a2.entityId,
                entityType = a2.entityType,
                connectionType = a2.connectionType,
                cursor = a2.cursor,
            }))
        end
    )
end