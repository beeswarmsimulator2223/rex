-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.ContentPlugin.useArrowPosition
-- Decompile time: 4.37 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Flags = require(Foundation.Utility.Flags)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local useTokens = require(Foundation.Providers.Style.useTokens)
local PLUGIN_SHADOW_SIZE = if not Flags.FoundationPluginShadowSize then
    Constants.SHADOW_SIZE
else
    Constants.PLUGIN_SHADOW_SIZE

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 17
    -- upvalues: useTokens (val), React (val), Radius (val), PopoverSide (val), PLUGIN_SHADOW_SIZE (val)
    -- types: a4: number, a5: number, a6: userdata?
    local u7 = useTokens()
    local v1 = {a3, u7}
    local u14 = React.useMemo(
        function() -- Line: 26; upvalues: a3 (val), Radius (upval), u7 (val)
            if a3 == Radius.XSmall then
                return u7.Size.Size_50
            end

            if a3 == Radius.Small then
                return u7.Size.Size_100
            end

            if a3 == Radius.Medium then
                return u7.Size.Size_200
            end

            if a3 == Radius.Large then
                return u7.Size.Size_300
            end

            return 0
        end,
        v1
    )

    return a1:map(function(a1)
        -- Line: 40
        -- upvalues: u14 (val), a3 (val), Radius (upval), a5 (val), a2 (val), PopoverSide (upval), a6 (val), a4 (val)
        -- upvalues: PLUGIN_SHADOW_SIZE (upval)
        -- types: a1: userdata
        local v1
        local Offset = a1.X.Offset
        local Offset_2 = a1.Y.Offset
        local v2 = u14

        if a3 == Radius.Circle then
            v2 = math.min(Offset, Offset_2) / 2
        end

        local v3 = v2 + a5
        local v4 = true

        if a2 ~= PopoverSide.Top then
            v4 = a2 == PopoverSide.Bottom
        end

        local v5 = if not v4 then Offset_2 else Offset

        if not a6 or typeof(a6) ~= "Instance" then
            v1 = v5 * a4
        else
            local v6
            local AbsoluteSize = a6.AbsoluteSize
            local X = if not v4 then AbsoluteSize.Y else AbsoluteSize.X
            local v7 = math.max(0, if a4 ~= 0 then if a4 ~= 0.5 then v5 - X else (v5 - X) / 2 else 0)
            local v8 = math.min(v5, v6 + X)
            v1 = if not (v7 <= v8) then
                if not (v5 < v6) then a5 else v5 - a5
            else
                (v7 + v8) / 2
        end

        local v9 = v5 - v3
        v1 = if not (v3 <= v9) then v5 / 2 else math.clamp(v1, v3, v9)

        if v4 then
            return UDim2.fromOffset(PLUGIN_SHADOW_SIZE + v1, PLUGIN_SHADOW_SIZE + (if a2 ~= PopoverSide.Top then 0 else Offset_2))
        end

        return UDim2.fromOffset(PLUGIN_SHADOW_SIZE + (if a2 ~= PopoverSide.Left then 0 else Offset), PLUGIN_SHADOW_SIZE + v1)
    end)
end