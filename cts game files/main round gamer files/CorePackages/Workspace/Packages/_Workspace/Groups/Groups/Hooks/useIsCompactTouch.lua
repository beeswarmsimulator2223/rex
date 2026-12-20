-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useIsCompactTouch
-- Decompile time: 0.64 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local SignalsReact = require(Parent.SignalsReact)
local CommunityListRouting = require(Groups.CommunityListRouting)

return function() -- Line: 7; upvalues: SignalsReact (val), CommunityListRouting (val)
    return SignalsReact.useSignalState(CommunityListRouting.getIsCompactTouch)
end