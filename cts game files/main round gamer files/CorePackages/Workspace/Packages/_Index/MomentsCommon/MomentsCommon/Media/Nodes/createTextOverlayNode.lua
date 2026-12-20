-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Nodes.createTextOverlayNode
-- Decompile time: 3.14 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.MomentsTypes)

local useSignalState = SignalsReact.useSignalState
local TextOverlayDisplay = require(MomentsCommon.Components.TextOverlayDisplay)

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.mediaNodeRegistry)

local u33 = Signals.createSignal(Enum.ScaleType.Crop)

local function TextOverlayLayer(a1)
    -- Line: 77
    -- upvalues: React (val), Signals (val), useSignalState (val), u33 (val), TextOverlayDisplay (val)
    -- types: a1: table
    local getResolution = a1.getResolution
    local v1 = {getResolution}
    local v2 = React.useMemo(
        function() -- Line: 89; upvalues: Signals (upval), getResolution (val)
            return Signals.createComputed(function(a1) -- Line: 90; upvalues: getResolution (upval)
                return getResolution(a1)
            end)
        end,
        v1
    )
    local v3 = useSignalState(a1.getItemSize)
    v1 = useSignalState(v2)
    local v4 = useSignalState(a1.getScaleType or u33)
    local v5 = v1

    if v1 == nil then
        v5 = v3
    end

    return React.createElement(
        TextOverlayDisplay,
        {
            draggable = false,
            editable = false,
            itemResolution = v5,
            itemSize = v3,
            scaleType = v4,
            textOverlayEdits = {a1.overlay},
        }
    )
end

return {
    kind = "text",
    create = function(a1, a2) -- Line: 119; upvalues: React (val), TextOverlayLayer (val)
        local overlay = a1.overlay
        assert(overlay ~= nil, "createTextOverlayNode: spec.overlay (a TextOverlayEdit) is required")

        local zIndex = a1.zIndex or overlay.zIndex

        return {
            kind = "text",
            usesDecoder = false,
            id = a1.id,
            assets = function() -- Line: 127
                return {}
            end,
            download = function() -- Line: 144
            end,
            zIndex = zIndex,
            render = function(a1) -- Line: 131; upvalues: React (upval), TextOverlayLayer (upval), overlay (val)
                return React.createElement(
                    TextOverlayLayer,
                    {
                        overlay = overlay,
                        getItemSize = a1.getItemSize,
                        getResolution = a1.getResolution,
                        getScaleType = a1.getScaleType,
                    }
                )
            end,
            dispose = function() -- Line: 148
            end,
        }
    end,
}