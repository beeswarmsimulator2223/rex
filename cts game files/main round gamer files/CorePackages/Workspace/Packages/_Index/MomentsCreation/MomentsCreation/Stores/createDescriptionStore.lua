-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createDescriptionStore
-- Decompile time: 0.90 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 35; upvalues: createSignal (val)
    local v1, v2 = createSignal("")
    local v3, v4 = createSignal(nil)
    local v5, v6 = createSignal(nil)
    local v7, v8 = createSignal(nil)
    local v9, v10 = createSignal(nil)
    local v11, v12 = createSignal(true)

    return {
        getDescription = v1,
        setDescription = v2,
        getGeneratedDescription = v3,
        setGeneratedDescription = v4,
        getGenerationToken = v5,
        setGenerationToken = v6,
        getGeneratedTextFeedback = v7,
        setGeneratedTextFeedback = v8,
        getGeneratedSummary = v9,
        setGeneratedSummary = v10,
        getCommentsEnabled = v11,
        setCommentsEnabled = v12,
    }
end