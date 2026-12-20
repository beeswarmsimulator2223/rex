-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.ZoomAnimatedFrame
-- Decompile time: 3.31 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local React = require(Parent.React)
local Otter = require(Parent.Otter)

function ZoomAnimatedFrame(a1) -- Line: 16; upvalues: React (val), Otter (val); types: a1: table
    local isZoomEnabled = a1.isZoomEnabled
    local u5 = React.useRef(nil)

    if u5.current == nil then
        u5.current = Otter.createSingleMotor(0)
    end

    assert(u5.current, "zoomMotorRef should always exist; assert only needed for the linter")

    local v1, u20 = React.useBinding(0)
    React.useEffect(
        function() -- Line: 28; upvalues: u5 (val), u20 (val)
            u5.current:onStep(u20)
        end,
        {}
    )

    local v2 = {isZoomEnabled}
    React.useEffect(
        function() -- Line: 33; upvalues: u5 (val), Otter (upval), isZoomEnabled (val), a1 (val)
            u5.current:setGoal(
                (Otter.spring(
                    if not isZoomEnabled then 0 else 1,
                    {frequency = if not a1.reducedMotion then 6.5 else 200}
                ))
            )
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Position = v1:map(function(a1_2) -- Line: 41; upvalues: a1 (val)
                local v1 = if not (a1_2 > 0.9) then a1_2 else 1
                return UDim2.fromOffset(-a1.expansionOffsetX * v1 / 2, -a1.expansionOffsetTop * v1)
            end),
            Size = v1:map(function(a1_2) -- Line: 48; upvalues: a1 (val)
                local v1 = if not (a1_2 > 0.9) then a1_2 else 1
                return UDim2.new(1, a1.expansionOffsetX * v1, 1, a1.expansionOffsetTop * v1 + a1.expansionOffsetBottom * v1)
            end),
        },
        a1.children
    )
end

return ZoomAnimatedFrame