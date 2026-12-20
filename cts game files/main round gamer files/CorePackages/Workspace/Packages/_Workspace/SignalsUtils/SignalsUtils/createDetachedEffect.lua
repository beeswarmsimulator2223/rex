-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SignalsUtils.SignalsUtils.createDetachedEffect
-- Decompile time: 2.63 ms

local Parent_2 = script.Parent.Parent
local createEffect = require(Parent_2.Signals).createEffect

return function(a1) -- Line: 8; upvalues: createEffect (val); types: a1: function
    local u1 = false
    local u2 = nil

    local function disposeEffect() -- Line: 12; upvalues: u1 (ref), u2 (ref)
        if not u1 then
            u1 = true

            if u2 ~= nil then
                u2:Fire()
            end
        end
    end

    local u6 = createEffect(function(a1_2) -- Line: 21; upvalues: a1 (val), disposeEffect (val)
        a1(a1_2, disposeEffect)
    end)

    if not u1 then
        local BindableEvent = Instance.new("BindableEvent")
        u2 = BindableEvent

        BindableEvent.Event:Once(function() -- Line: 30; upvalues: BindableEvent (val), u2 (ref), u6 (val)
            BindableEvent:Destroy()

            u2 = nil
            u6()
        end)
    else
        u6()
    end
end