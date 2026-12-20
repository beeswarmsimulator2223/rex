-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.getSidebarEntryIdentifier
-- Decompile time: 0.63 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent

require(Parent.Signals)

local getSavedEntryIdentifier = require(Groups.Common.getSavedEntryIdentifier)

return function(a1, a2) -- Line: 12; upvalues: getSavedEntryIdentifier (val); types: a1: string
    return getSavedEntryIdentifier(a1, "groupSidebar", a2)
end