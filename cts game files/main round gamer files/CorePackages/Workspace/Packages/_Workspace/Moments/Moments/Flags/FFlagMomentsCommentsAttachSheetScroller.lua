-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCommentsAttachSheetScroller
-- Decompile time: 0.46 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local SharedFlags = require(Parent.SharedFlags)

return game:DefineFastFlag("MomentsCommentsAttachSheetScroller", false)
    and SharedFlags.FFlagMomentsComments