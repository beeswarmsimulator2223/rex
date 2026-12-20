-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.GetCommentCollectionStore
-- Decompile time: 1.46 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local GetCommentSessionFiltersStore = require(script.Parent.GetCommentSessionFiltersStore)
local createCommentCollectionStore = require(script.createCommentCollectionStore)

return Signals.createComputed(function(a1)
    -- Line: 9
    -- upvalues: createCommentCollectionStore (val), GetCommentSessionFiltersStore (val)
    return createCommentCollectionStore({sessionFilters = GetCommentSessionFiltersStore(false)})
end)