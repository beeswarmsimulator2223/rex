-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Hooks.useReportedFrameSize
-- Decompile time: 2.52 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local uiScale = require(RecycledInlineLayout.Utils.uiScale)
local useReportedSize = require(RecycledInlineLayout.Hooks.useReportedSize)

local function offsetSize(a1) -- Line: 13; upvalues: uiScale (val); types: a1: userdata
    local v1 = uiScale(a1)

    if v1 == 0 then
        return nil
    end

    local v2 = a1.AbsoluteSize / v1

    return Vector2.new(math.round(v2.X * 100) / 100, math.round(v2.Y * 100) / 100)
end

return function() -- Line: 25; upvalues: React (val), Signals (val), useReportedSize (val), uiScale (val)
    local u3 = React.useState(function() -- Line: 26; upvalues: Signals (upval)
        local v1, v2 = Signals.createSignal(nil)
        return {size = v1, setSize = v2}
    end)
    useReportedSize(u3.size)

    return React.useCallback(
        function(a1) -- Line: 31; upvalues: uiScale (upval), u3 (val); types: a1: userdata
            local v1
            local v2 = uiScale(a1)

            if v2 ~= 0 then
                local v3 = a1.AbsoluteSize / v2
                v1 = Vector2.new(math.round(v3.X * 100) / 100, math.round(v3.Y * 100) / 100)
            else
                v1 = nil
            end

            if v1 ~= nil then
                u3.setSize(v1)
            end
        end,
        {u3}
    )
end