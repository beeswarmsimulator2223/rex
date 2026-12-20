-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.builders
-- Decompile time: 1.04 ms

require(script.Parent.Types)

local AvatarMoment = require(script.Parent.Builders.AvatarMoment)
local Snapshot3D = require(script.Parent.Builders.Snapshot3D)
local Flags = require(script.Parent.Builders.Snapshot3D.Flags)
local v1 = {AvatarMoment = AvatarMoment}

if Flags.MomentScenesSnapshot3D
    and Flags.CaptureServiceGetScreenshotCaptureObject
    and Flags.CaptureServiceScene3DSnapshot then
    v1.Snapshot3D = Snapshot3D
end

return (table.freeze(v1))