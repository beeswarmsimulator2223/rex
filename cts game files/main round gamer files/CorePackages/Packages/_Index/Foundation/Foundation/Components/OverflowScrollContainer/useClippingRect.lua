-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OverflowScrollContainer.useClippingRect
-- Decompile time: 3.43 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local Instance = Wrappers.Instance
local Signal = Wrappers.Signal

return function(a1)
    -- Line: 20
    -- upvalues: React (val), Signal (val), Instance (val), Connection (val)
    -- types: a1: table
    local v1, u8 = React.useBinding(Rect.new(Vector2.zero, Vector2.zero))
    local v2, u13 = React.useState(true)

    React.useEffect(
        function()
            -- Line: 26
            -- upvalues: a1 (val), u13 (val), u8 (val), Signal (upval), Instance (upval), Connection (upval)
            local current = a1.current

            if current and current:IsA("GuiObject") then
                local u31 = nil
                local Parent = current.Parent

                while Parent do
                    if Parent:IsA("GuiObject") and Parent.ClipsDescendants then
                        u31 = Parent
                        break
                    end

                    Parent = Parent.Parent
                end

                u13(u31 ~= nil)

                if not u31 then
                    u31 = current
                end

                local function update() -- Line: 47; upvalues: u31 (ref), current (val), u8 (upval)
                    if u31 then
                        local AbsolutePosition = current.AbsolutePosition
                        u8(Rect.new(u31.AbsolutePosition - AbsolutePosition, u31.AbsolutePosition + u31.AbsoluteSize - AbsolutePosition))
                    end
                end

                local u35 = {}
                u35[1] = Signal.Connect(Instance.GetPropertyChangedSignal(current, "AbsolutePosition"), update)

                if u31 then
                    table.insert(u35, (Signal.Connect(Instance.GetPropertyChangedSignal(u31, "AbsolutePosition"), update)))
                    table.insert(u35, (Signal.Connect(Instance.GetPropertyChangedSignal(u31, "AbsoluteSize"), update)))
                end

                if u31 then
                    local AbsolutePosition = current.AbsolutePosition
                    u8(Rect.new(u31.AbsolutePosition - AbsolutePosition, u31.AbsolutePosition + u31.AbsoluteSize - AbsolutePosition))
                end

                return function() -- Line: 75; upvalues: u35 (val), Connection (upval)
                    for i, j in u35 do
                        Connection.Disconnect(j)
                    end
                end
            end
        end,
        {}
    )

    return v1, v2
end