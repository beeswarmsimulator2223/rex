-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Nodes.createStickerOverlayNode
-- Decompile time: 4.19 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.MomentsTypes)

local useSignalState = SignalsReact.useSignalState
local StickerOverlay = require(MomentsCommon.Components.StickerOverlay)
local OverlayDisplay = require(MomentsCommon.Components.OverlayDisplay)

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.mediaNodeRegistry)

local overlayScale = require(MomentsCommon.Media.overlayScale)
local GetFFlagMomentsStickerOverlayMediaRect = require(MomentsCommon.Flags.GetFFlagMomentsStickerOverlayMediaRect)
local u45 = Signals.createSignal(Enum.ScaleType.Crop)

local function StickerOverlayLayer(a1)
    -- Line: 85
    -- upvalues: React (val), Signals (val), useSignalState (val), u45 (val), OverlayDisplay (val), StickerOverlay (val)
    -- types: a1: table
    local getResolution = a1.getResolution
    local v1 = {getResolution}
    local v2 = React.useMemo(
        function() -- Line: 97; upvalues: Signals (upval), getResolution (val)
            return Signals.createComputed(function(a1) -- Line: 98; upvalues: getResolution (upval)
                return getResolution(a1)
            end)
        end,
        v1
    )
    local v3 = useSignalState(a1.getItemSize)
    v1 = useSignalState(v2)
    local v4 = useSignalState(a1.getScaleType or u45)
    local v5 = v1

    if v1 == nil then
        v5 = v3
    end

    return React.createElement(
        OverlayDisplay,
        {
            draggable = false,
            editable = false,
            overlayComponent = StickerOverlay,
            itemResolution = v5,
            itemSize = v3,
            scaleType = v4,
            overlayEdits = {a1.overlay},
        }
    )
end

local function LegacyStickerOverlayLayer(a1)
    -- Line: 138
    -- upvalues: useSignalState (val), overlayScale (val), React (val), StickerOverlay (val)
    -- types: a1: table
    return React.createElement(
        StickerOverlay,
        {
            draggable = false,
            editable = false,
            additionalScale = overlayScale(1, (useSignalState(a1.getItemSize)).X),
            overlayEdit = a1.overlay,
        }
    )
end

return {
    kind = "sticker",
    create = function(a1, a2)
        -- Line: 151
        -- upvalues: GetFFlagMomentsStickerOverlayMediaRect (val), React (val), LegacyStickerOverlayLayer (val)
        -- upvalues: StickerOverlayLayer (val)
        local overlay = a1.overlay
        assert(overlay ~= nil, "createStickerOverlayNode: spec.overlay (a StickerOverlayEdit) is required")

        local zIndex = a1.zIndex or overlay.zIndex

        return {
            kind = "sticker",
            usesDecoder = false,
            id = a1.id,
            assets = function() -- Line: 163
                return {}
            end,
            download = function() -- Line: 189
            end,
            zIndex = zIndex,
            render = function(a1)
                -- Line: 167
                -- upvalues: GetFFlagMomentsStickerOverlayMediaRect (upval), React (upval)
                -- upvalues: LegacyStickerOverlayLayer (upval), overlay (val), StickerOverlayLayer (upval)
                if not GetFFlagMomentsStickerOverlayMediaRect() then
                    return React.createElement(
                        LegacyStickerOverlayLayer,
                        {overlay = overlay, getItemSize = a1.getItemSize}
                    )
                end

                return React.createElement(
                    StickerOverlayLayer,
                    {
                        overlay = overlay,
                        getItemSize = a1.getItemSize,
                        getResolution = a1.getResolution,
                        getScaleType = a1.getScaleType,
                    }
                )
            end,
            dispose = function() -- Line: 193
            end,
        }
    end,
}