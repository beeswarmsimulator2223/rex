-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailItem.getIndicatorRing
-- Decompile time: 2.43 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ControlState = require(Foundation.Enums.ControlState)

require(Foundation.Providers.Style.Tokens)
require(Foundation.Components.Types)

local blendColors = require(Foundation.Utility.blendColors)
local getStateLayerStyle = require(Foundation.Components.Interactable.getStateLayerStyle)
local mapBindable = require(Foundation.Utility.mapBindable)

local function getSolidColor(a1) -- Line: 16; upvalues: mapBindable (val)
    return mapBindable(
        a1,
        function(a1) -- Line: 17
            return {Transparency = 0, Color3 = a1.Color3}
        end
    )
end

local function getStateOverlay(a1, a2) -- Line: 26; upvalues: ControlState (val), getStateLayerStyle (val)
    if a2 ~= ControlState.Hover
        and a2 ~= ControlState.Pressed
        and a2 ~= ControlState.SelectedPressed then
        return nil
    end

    local v1 = getStateLayerStyle(a1, nil, a2)

    if v1.Color3 == nil then
        return nil
    end

    return {Color3 = v1.Color3, Transparency = v1.Transparency or 0}
end

local function getBlendedSurface(a1, a2)
    -- Line: 41
    -- upvalues: mapBindable (val), blendColors (val)
    -- types: a2: table
    return mapBindable(
        a1,
        function(a1) -- Line: 42; upvalues: blendColors (upval), a2 (val)
            return blendColors(a1, a2)
        end
    )
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 49
    -- upvalues: getStateOverlay (val), mapBindable (val), blendColors (val)
    -- types: a3: number?, a4: boolean, a5: boolean
    if a3 ~= nil and not a4 then
        return a2, nil
    end

    local v1 = false

    if a3 ~= nil then
        v1 = a5
    end

    local Shift_200 = if not v1 then a2 else a1.Color.Shift.Shift_200
    local u28 = getStateOverlay(a1, a6)
    local v2 = if u28 == nil then
        Shift_200
    else
        mapBindable(
            Shift_200,
            function(a1) -- Line: 42; upvalues: blendColors (upval), u28 (val)
                return blendColors(a1, u28)
            end
        )

    if v1 then
        return v2,
            (mapBindable(
                a2,
                function(a1) -- Line: 17
                    return {Transparency = 0, Color3 = a1.Color3}
                end
            ))
    end

    return v2, nil
end