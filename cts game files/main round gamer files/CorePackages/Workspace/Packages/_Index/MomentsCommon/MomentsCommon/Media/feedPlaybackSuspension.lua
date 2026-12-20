-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.feedPlaybackSuspension
-- Decompile time: 0.33 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local v1, v2 = require(Parent.Signals).createSignal(false)

return {getSuspended = v1, setSuspended = v2}