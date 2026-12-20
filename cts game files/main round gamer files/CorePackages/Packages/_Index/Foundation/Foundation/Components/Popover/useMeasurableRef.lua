-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.useMeasurableRef
-- Decompile time: 3.17 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Components.Types)

local React = require(Parent.React)
local Signal = require(Parent.Signal)

local function createSignal() -- Line: 34; upvalues: Signal (val)
    local u2, v1 = Signal.createSignal()
    return {
        signal = {
            Connect = function(a1, a2) -- Line: 39; upvalues: u2 (val); types: a2: function
                local u6 = u2:subscribe(a2)
                return {
                    Disconnect = function() -- Line: 43; upvalues: u6 (val)
                        u6:unsubscribe()
                    end,
                }
            end,
        },
        fire = v1,
    }
end

local u17 = {}
u17.__index = u17

function u17.new(a1, a2) -- Line: 57; upvalues: u17 (val), createSignal (val); types: a1: userdata, a2: userdata
    local v1 = {AbsolutePosition = a1, AbsoluteSize = a2, _signals = {}}
    local v2 = setmetatable(v1, u17)
    v2._signals.AbsolutePosition = createSignal()
    v2._signals.AbsoluteSize = createSignal()

    return v2
end

function u17.GetPropertyChangedSignal(a1, a2) -- Line: 70; types: a1: table, a2: string
    if a1._signals[a2] then
        return a1._signals[a2].signal
    end

    error((("%* is not a valid property name."):format(a2)))
end

function u17:SetPosition(a2) -- Line: 77; types: self: table, a2: userdata
    if self.AbsolutePosition ~= a2 then
        self.AbsolutePosition = a2
        self._signals.AbsolutePosition.fire(a2)
    end
end

function u17:SetSize(a2) -- Line: 84; types: self: table, a2: userdata
    if self.AbsoluteSize ~= a2 then
        self.AbsoluteSize = a2
        self._signals.AbsoluteSize.fire(a2)
    end
end

function useMeasurableRef(a1, a2) -- Line: 91; upvalues: React (val), u17 (val); types: a1: userdata, a2: userdata?
    local u5 = React.useRef(nil)

    if u5.current == nil then
        u5.current = u17.new(a1, a2 or Vector2.one)
    end

    local v1 = {a1}
    React.useEffect(
        function() -- Line: 97; upvalues: u5 (val), a1 (val)
            u5.current:SetPosition(a1)
        end,
        v1
    )

    v1 = {a2}
    React.useEffect(
        function() -- Line: 101; upvalues: u5 (val), a2 (val)
            u5.current:SetSize(a2 or Vector2.one)
        end,
        v1
    )

    return u5
end

return useMeasurableRef