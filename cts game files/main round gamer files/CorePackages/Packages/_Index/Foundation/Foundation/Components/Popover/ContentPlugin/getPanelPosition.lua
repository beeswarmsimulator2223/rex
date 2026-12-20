-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.ContentPlugin.getPanelPosition
-- Decompile time: 4.00 ms

local Foundation = script:FindFirstAncestor("Foundation")
local PopoverAlign = require(Foundation.Enums.PopoverAlign)
local PopoverSide = require(Foundation.Enums.PopoverSide)

require(Foundation.Providers.StudioPanels.Types)

return function(a1, a2, a3, a4, a5)
    -- Line: 24
    -- upvalues: PopoverAlign (val), PopoverSide (val)
    -- types: a3: userdata?, a4: number?, a5: number?
    local offset = 0
    local offset_2 = 0
    local position = a1
    local position_2 = a2

    if type(a1) == "table" then
        offset = a1.offset
        position = a1.position
    end

    if type(a2) == "table" then
        offset_2 = a2.offset
        position_2 = a2.position
    end

    local v1 = offset_2
    local v2 = offset + (a5 or 0)
    local v3 = 0

    if position_2 == PopoverAlign.Center then
        v3 = 0.5
        offset_2 = 0
    elseif position_2 == PopoverAlign.End then
        v3 = 1
        offset_2 = -offset_2
    end

    local v4 = nil
    local zero = nil
    local v5 = nil

    if position == PopoverSide.Top then
        v4 = Vector2.new(offset_2, -v2)
        zero = Vector2.new(v3, 0)
        v5 = Vector2.new(v3, 1)
    elseif position == PopoverSide.Bottom then
        v4 = Vector2.new(offset_2, v2)
        zero = Vector2.new(v3, 1)
        v5 = Vector2.new(v3, 0)
    elseif position == PopoverSide.Left then
        v4 = Vector2.new(-v2, offset_2)
        zero = Vector2.new(0, v3)
        v5 = Vector2.new(1, v3)
    elseif position == PopoverSide.Right then
        v4 = Vector2.new(v2, offset_2)
        zero = Vector2.new(1, v3)
        v5 = Vector2.new(0, v3)
    end

    local v6 = a4 or 0

    if v6 > 0 then
        local v7 = true

        if position ~= PopoverSide.Top then
            v7 = position == PopoverSide.Bottom
        end

        local v8 = v6 * 2
        local v9 = v6 * 2

        if not v7 then
            v8 = v8 + v2
            v9 = v9 + v1
        else
            v8 = v8 + v1
            v9 = v9 + v2
        end

        v4 = v4 + Vector2.new(v5.X * v8 - v6, v5.Y * v9 - v6)
    end

    if a3 then
        v4 = a3
        zero = Vector2.zero
    end

    return {targetAnchorPoint = zero, subjectAnchorPoint = v5, offset = v4}
end