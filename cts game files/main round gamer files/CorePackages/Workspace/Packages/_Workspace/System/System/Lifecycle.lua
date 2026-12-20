-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.System.System.Lifecycle
-- Decompile time: 5.35 ms

local Parent = (script:FindFirstAncestor("System")).Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createEffect = Signals.createEffect
local u11 = {}
u11.__index = u11

function u11.new(a1) -- Line: 36; upvalues: u11 (val), createSignal (val), createEffect (val); types: a1: table?
    local u4 = setmetatable(
        {},
        u11
    )
    local defaultVisible = false
    local defaultEnabled = false

    if a1 then
        defaultVisible = a1.defaultVisible
        defaultEnabled = a1.defaultEnabled
    end

    local u12, u13 = createSignal(defaultVisible)
    local u17, v1 = createSignal(defaultEnabled)
    u4.getVisible = u12
    u4.setVisible = u13
    u4.getEnabled = u17
    u4.setEnabled = v1
    local u20 = {}
    local u21 = {}
    local u24 = createEffect(function(a1) -- Line: 58; upvalues: u12 (val), u4 (val), u20 (val), u13 (val)
        local v1 = u12(a1)

        if u4.getEnabled(false) then
            local v2

            for i, j in u20 do
                v2 = j(v1)

                if type(v2) == "boolean" and v2 ~= v1 then
                    u13(v2)
                    return
                end
            end
        end
    end)
    local u27 = createEffect(function(a1) -- Line: 71; upvalues: u17 (val), u21 (val)
        local v1 = u17(a1)

        for i, j in u21 do
            j(v1)
        end
    end)

    function u4.dispose(a1) -- Line: 78; upvalues: u24 (val), u27 (val)
        u24()
        u27()
    end

    function u4.onVisibilityChanged(a1, a2) -- Line: 83; upvalues: u20 (val); types: a2: function
        table.insert(u20, a2)
        return function() -- Line: 86; upvalues: u20 (upval), a2 (val)
            local v1 = table.find(u20, a2)

            if v1 then
                table.remove(u20, v1)
            end
        end
    end

    function u4.onEnabledChanged(a1, a2) -- Line: 94; upvalues: u21 (val), u17 (val); types: a2: function
        table.insert(u21, a2)
        a2(u17(false))

        return function() -- Line: 97; upvalues: u21 (upval), a2 (val)
            local v1 = table.find(u21, a2)

            if v1 then
                table.remove(u21, v1)
            end
        end
    end

    return u4
end

return u11