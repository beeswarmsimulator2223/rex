-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.defaultMediaNodeRegistry
-- Decompile time: 1.13 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local mediaNodeRegistry = require(MomentsCommon.Media.mediaNodeRegistry)
local createVideoNode = require(MomentsCommon.Media.Nodes.createVideoNode)
local createMusicNode = require(MomentsCommon.Media.Nodes.createMusicNode)
local createTtsNode = require(MomentsCommon.Media.Nodes.createTtsNode)
local createScreenshotNode = require(MomentsCommon.Media.Nodes.createScreenshotNode)
local createTextOverlayNode = require(MomentsCommon.Media.Nodes.createTextOverlayNode)
local createStickerOverlayNode = require(MomentsCommon.Media.Nodes.createStickerOverlayNode)
local GetFFlagMomentsStickerButton = require(MomentsCommon.Flags.GetFFlagMomentsStickerButton)

return function()
    -- Line: 29
    -- upvalues: mediaNodeRegistry (val), createVideoNode (val), createMusicNode (val), createTtsNode (val)
    -- upvalues: createScreenshotNode (val), createTextOverlayNode (val), GetFFlagMomentsStickerButton (val)
    -- upvalues: createStickerOverlayNode (val)
    local v1 = mediaNodeRegistry()
    v1.register(createVideoNode)
    v1.register(createMusicNode)
    v1.register(createTtsNode)
    v1.register(createScreenshotNode)
    v1.register(createTextOverlayNode)

    if GetFFlagMomentsStickerButton() then
        v1.register(createStickerOverlayNode)
    end

    return v1
end