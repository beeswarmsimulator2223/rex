-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.registerOverviewPaneActions
-- Decompile time: 0.50 ms

local Parent = script:FindFirstAncestor("Groups").Parent
return function() -- Line: 6; upvalues: Parent (val)
    require(Parent.GroupPeekSdui).registerGroupAnnouncementActions()
end