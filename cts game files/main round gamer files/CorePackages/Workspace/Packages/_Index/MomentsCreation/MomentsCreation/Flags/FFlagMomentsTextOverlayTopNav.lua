-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Flags.FFlagMomentsTextOverlayTopNav
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local MomentsCommon = require(Parent.MomentsCommon)

return game:DefineFastFlag("MomentsTextOverlayTopNav", false)
    and MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign