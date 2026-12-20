-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Reframe.createReframeSession
-- Decompile time: 0.68 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
require(MomentsCreation.Types.CreationFlowTypes)

local createEditSession = require(MomentsCreation.Stores.createEditSession)
require(MomentsCreation.Reframe.reframeModes)

return function() -- Line: 21; upvalues: createEditSession (val)
    local u1 = createEditSession()
    local u2 = nil

    return {
        getDraft = u1.getDraft,
        getIsDirty = u1.getIsDirty,
        begin = function(a1) -- Line: 27; upvalues: u2 (ref), u1 (val)
            u2 = a1
            u1.begin(a1)
        end,
        update = u1.update,
        commit = function() -- Line: 32; upvalues: u1 (val), u2 (ref)
            local v1 = u1.commit()
            u2 = v1

            return v1
        end,
        discard = u1.discard,
        getBaseline = function() -- Line: 38; upvalues: u2 (ref)
            return u2
        end,
    }
end