-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.ContentPlugin.usePanelSizing
-- Decompile time: 6.31 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Constants = require(Foundation.Constants)

require(Foundation.Providers.StudioPanels.Types)
require(Foundation.Enums.PopoverAlign)
require(Foundation.Enums.PopoverSide)

local React = require(Parent.React)
local positioning = require(script.Parent.Parent.positioning)
local SHADOW_SIZE = Constants.SHADOW_SIZE

local function useConnectSignals(a1, a2, a3) -- Line: 28; upvalues: React (val); types: a1: userdata?, a2: table
    local v1 = {a1, a3}
    React.useLayoutEffect(
        function() -- Line: 34; upvalues: a1 (val), a2 (val), a3 (val)
            local u0 = {}

            if a1 ~= nil then
                local PropertyChangedSignal, v1
                local v2 = nil
                local v3 = nil

                for i, j in a2, v2, v3 do
                    PropertyChangedSignal = a1:GetPropertyChangedSignal(j)
                    v1 = if type(a3) ~= "table" then
                        a3
                    else
                        function() -- Line: 40; upvalues: a3 (upval)
                            a3.current()
                        end
                    u0[j] = (PropertyChangedSignal:Connect(v1))
                end
            end

            return function() -- Line: 47; upvalues: u0 (val)
                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v1
    )
end

return function(a1, a2, a3, a4, a5)
    -- Line: 55
    -- upvalues: React (val), positioning (val), SHADOW_SIZE (val)
    -- types: a3: userdata?, a4: number?
    local v1, u10 = React.useBinding(UDim2.new())
    local v2, u16 = React.useBinding(UDim2.new())
    local u20 = React.useRef(nil)
    local u24 = React.useRef(function() -- Line: 66
    end)
    local v3 = {a3, a1, a2, a4, a5}
    local u34 = React.useCallback(
        function()
            -- Line: 68
            -- upvalues: a3 (val), a1 (val), a2 (val), a4 (val), positioning (upval), SHADOW_SIZE (upval), u16 (val)
            -- upvalues: u10 (val), a5 (val), u20 (val)
            if not a3 then
                return
            end

            local AbsoluteSize = a3.AbsoluteSize
            local position = if type(a1) ~= "table" then a1 else a1.position
            local offset = if type(a1) ~= "table" then 0 else a1.offset
            local offset_2 = 0

            if type(a2) == "table" then
                offset_2 = a2.offset
            end

            local v1 = a4 or 0
            local u46 = (positioning.calculatePopoverBounds(position, offset, offset_2, v1, AbsoluteSize))
                + Vector2.new(SHADOW_SIZE * 2, SHADOW_SIZE * 2)

            u16(UDim2.fromOffset(AbsoluteSize.X, AbsoluteSize.Y))
            u10(UDim2.fromOffset(u46.X, u46.Y))

            local AbsolutePosition = a3.AbsolutePosition

            if a5 then
                if u20.current then
                    task.cancel(u20.current)
                end

                u20.current = task.spawn(function() -- Line: 100; upvalues: a5 (upval), u46 (val)
                    a5.setSizeAsync(u46)
                end)
            end
        end,
        v3
    )
    u24.current = u34
    local u35 = {"AbsoluteSize"}
    local v4 = {a3, u24}

    React.useLayoutEffect(
        function() -- Line: 34; upvalues: a3 (val), u35 (val), u24 (val)
            local u0 = {}

            if a3 ~= nil then
                local PropertyChangedSignal, v1
                local v2 = nil
                local v3 = nil

                for i, j in u35, v2, v3 do
                    PropertyChangedSignal = a3:GetPropertyChangedSignal(j)
                    v1 = if type(u24) ~= "table" then
                        u24
                    else
                        function() -- Line: 40; upvalues: u24 (upval)
                            u24.current()
                        end
                    u0[j] = (PropertyChangedSignal:Connect(v1))
                end
            end

            return function() -- Line: 47; upvalues: u0 (val)
                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v4
    )

    local v5 = {u34}
    React.useLayoutEffect(
        function() -- Line: 109; upvalues: u34 (val)
            u34()
        end,
        v5
    )

    React.useEffect(
        function() -- Line: 113; upvalues: u20 (val)
            return function() -- Line: 114; upvalues: u20 (upval)
                if u20.current then
                    task.cancel(u20.current)
                end
            end
        end,
        {}
    )

    return v1, v2
end