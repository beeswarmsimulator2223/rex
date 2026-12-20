-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.GetCommentSessionFiltersStore
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createCommentSessionFiltersStore = require(script.createCommentSessionFiltersStore)

return Signals.createComputed(function(a1) -- Line: 6; upvalues: createCommentSessionFiltersStore (val)
    return createCommentSessionFiltersStore()
end)