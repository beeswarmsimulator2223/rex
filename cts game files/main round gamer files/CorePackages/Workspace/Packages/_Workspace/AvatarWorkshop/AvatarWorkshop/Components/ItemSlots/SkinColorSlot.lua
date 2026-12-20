-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ItemSlots.SkinColorSlot
-- Decompile time: 3.03 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local u18 = Color3.new(1, 1, 1)

local function deduplicateColors(a1) -- Line: 27; types: a1: table
    local v1
    local v2 = {}
    local v3 = {}

    for i, j in a1 do
        v1 = tostring(j)

        if not v3[v1] then
            table.insert(v2, j)

            v3[v1] = true
        end
    end

    return v2
end

local function generateColorSequence(a1) -- Line: 54; types: a1: table
    local v1 = #a1
    local v2 = 1 / (v1 - 1 + 1.6)
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        table.insert(v3, (ColorSequenceKeypoint.new(if i ~= 1 then if i ~= v1 then (i - 1 + 0.8) * v2 else 1 else 0, j)))
    end

    return ColorSequence.new(v3)
end

return function(a1)
    -- Line: 80
    -- upvalues: useTokens (val), React (val), deduplicateColors (val), generateColorSequence (val), Foundation (val)
    -- upvalues: u18 (val)
    -- types: a1: table
    local v1 = useTokens()
    local useMemo = React.useMemo
    local v2 = {a1.skinColors}
    local u8 = useMemo(
        function() -- Line: 83; upvalues: deduplicateColors (upval), a1 (val)
            return (deduplicateColors(a1.skinColors))
        end,
        v2
    )
    local v3 = {u8}
    local v4 = React.useMemo(
        function() -- Line: 89; upvalues: u8 (val), generateColorSequence (upval)
            if #u8 > 1 then
                return (generateColorSequence(u8))
            end

            return nil
        end,
        v3
    )

    if #u8 == 0 then
        return nil
    end

    return React.createElement(
        Foundation.View,
        {
            tag = "position-center-center anchor-center-center radius-circle",
            Size = UDim2.fromScale(0.4, 0.4),
            backgroundStyle = {Transparency = 0, Color3 = if not v4 then u8[1] else u18},
            stroke = {Thickness = 2, Color = v1.Color.System.Contrast.Color3},
        },
        {
            Gradient = if not v4 then nil else React.createElement(
                "UIGradient",
                {Rotation = 45, Color = v4}
            ),
        }
    )
end