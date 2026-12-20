-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.AnimatedBar
-- Decompile time: 7.67 ms

local Songbird = script:FindFirstAncestor("Songbird")
local Cryo = require(Songbird.Parent.Cryo)
local React = require(Songbird.Parent.React)
local ReactOtter = require(Songbird.Parent.ReactOtter)
local Foundation = require(Songbird.Parent.Foundation)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useTokens = Foundation.Hooks.useTokens
local u25 = {isMoving = true, staticHeight = 0.5}
u25.heightRange = NumberRange.new(0.3, 1)
u25.width = UDim.new(1, 0)
local u35 = Random.new()

return function(a1)
    -- Line: 34
    -- upvalues: Cryo (val), u25 (val), useTokens (val), useCallback (val), u35 (val), ReactOtter (val), useEffect (val)
    -- upvalues: React (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u25, a1)
    local v1 = useTokens()
    local v2 = {u6.heightRange}
    local u13 = useCallback(
        function() -- Line: 38; upvalues: u35 (upval), u6 (val)
            return u35:NextNumber(u6.heightRange.Min, u6.heightRange.Max)
        end,
        v2
    )
    local v3, u19 = ReactOtter.useAnimatedBinding(u13())
    local v4 = {u19, u6.isMoving, u6.staticHeight}

    useEffect(
        function() -- Line: 44; upvalues: u6 (val), u13 (val), u19 (val), ReactOtter (upval)
            local u0 = true
            task.spawn(function()
                -- Line: 47
                -- upvalues: u0 (ref), u6 (upval), u13 (upval), u19 (upval), ReactOtter (upval)
                local staticHeight

                while u0 do
                    staticHeight = if not u6.isMoving then u6.staticHeight else u13()
                    u19(
                        ReactOtter.ease(
                            staticHeight,
                            {duration = 0.25, easingStyle = Enum.EasingStyle.Linear}
                        )
                    )

                    task.wait(0.25)
                end
            end)

            return function() -- Line: 60; upvalues: u0 (ref)
                u0 = false
            end
        end,
        v4
    )

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            LayoutOrder = u6.layoutOrder,
            Size = v3:map(function(a1) -- Line: 67; upvalues: u6 (val); types: a1: number
                return UDim2.new(u6.width, UDim.new(a1, 0))
            end),
            BackgroundColor3 = v1.Color.ActionSubEmphasis.Background.Color3,
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.5, 0)}
            ),
        }
    )
end