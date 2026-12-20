-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Hooks.useAnimation
-- Decompile time: 7.07 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local TweenService = game:GetService("TweenService")
local u14 = {
    linear = Enum.EasingStyle.Linear,
    quadratic = Enum.EasingStyle.Quad,
    cubic = Enum.EasingStyle.Cubic,
}

local function stopTween(a1) -- Line: 32; types: a1: table
    if a1.current then
        a1.current:Cancel()

        a1.current = nil
    end
end

local function isApproximatelyEqual(a1, a2) -- Line: 40; types: a1: number, a2: number
    return (math.abs(a1 - a2)) < 0.001
end

return function(a1) -- Line: 44; upvalues: React (val), u14 (val), TweenService (val); types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(nil)
    local useEffect = React.useEffect
    local v1 = {
        a1.startOffset,
        a1.endOffset,
        a1.duration,
        a1.easingStyle,
        a1.setAnimationOffset,
    }

    useEffect(
        function() -- Line: 48; upvalues: a1 (val), u8 (val), u14 (upval), u4 (val), TweenService (upval)
            local startOffset = a1.startOffset
            local v1 = a1.endOffset or 0
            local v2 = a1.duration or 0.2
            local v3 = a1.easingStyle or "quadratic"

            if (math.abs(startOffset - v1)) < 0.001 then
                return
            end

            local NumberValue = Instance.new("NumberValue")
            NumberValue.Value = startOffset
            u8.current = startOffset
            local quadratic = u14[v3] or u14.quadratic
            local v4 = TweenInfo.new(v2, quadratic, Enum.EasingDirection.Out)
            local v5 = u4

            if v5.current then
                v5.current:Cancel()

                v5.current = nil
            end

            u4.current = TweenService:Create(
                NumberValue,
                v4,
                {Value = v1}
            )
            local u64 = (NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 75
                -- upvalues: NumberValue (val), u8 (upval), a1 (upval)
                local Value = NumberValue.Value

                if u8.current == nil or not ((math.abs(Value - u8.current)) < 0.001) then
                    u8.current = Value
                    a1.setAnimationOffset(Value)
                end
            end)

            if u4.current then
                u4.current.Completed:Connect(function()
                    -- Line: 84
                    -- upvalues: u64 (val), NumberValue (val), u4 (upval), u8 (upval)
                    u64:Disconnect()
                    NumberValue:Destroy()

                    u4.current = nil
                    u8.current = nil
                end)

                u4.current:Play()
            end

            return function() -- Line: 93; upvalues: u64 (val), u4 (upval), NumberValue (val), u8 (upval)
                u64:Disconnect()

                local v1 = u4

                if v1.current then
                    v1.current:Cancel()

                    v1.current = nil
                end

                NumberValue:Destroy()

                u8.current = nil
            end
        end,
        v1
    )
end