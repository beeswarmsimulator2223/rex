-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents["init.storybook"]
-- Decompile time: 0.30 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
return {
    name = VirtualEvents.Name,
    roact = require(VirtualEvents.Parent.RoactCompat),
    storyRoots = {VirtualEvents},
}