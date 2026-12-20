-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.usePointerPosition
-- Decompile time: 2.04 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Wrappers = require(Foundation.Utility.Wrappers)
local Signal = Wrappers.Signal
local Connection = Wrappers.Connection

return function(a1) -- Line: 10; upvalues: React (val), Signal (val), Connection (val); types: a1: userdata?
    local v1, u5 = React.useBinding(Vector2.zero)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 13; upvalues: a1 (val), u5 (val), Signal (upval), Connection (upval)
            if not a1 then
                return
            end

            local function setPositionFromInput(a1) -- Line: 18; upvalues: u5 (upval); types: a1: userdata
                if 0 < a1.Position.X or 0 < a1.Position.Y then
                    u5(Vector2.new(a1.Position.X, a1.Position.Y))
                end
            end

            local u2 = {}
            local v1 = Signal.Connect(a1.InputBegan, setPositionFromInput)
            local v2 = Signal.Connect(a1.InputChanged, setPositionFromInput)
            u2[1] = v1
            u2[2] = v2
            u2[3] = Signal.Connect(a1.InputEnded, setPositionFromInput)

            return function() -- Line: 30; upvalues: u2 (val), Connection (upval)
                for i, j in u2 do
                    Connection.Disconnect(j)
                end
            end
        end,
        v2
    )

    return v1
end