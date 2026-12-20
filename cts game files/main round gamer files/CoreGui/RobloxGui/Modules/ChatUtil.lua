-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ChatUtil
-- Decompile time: 1.72 ms

return {
    Signal = function() -- Line: 4
        local v1 = {}
        local BindableEvent = Instance.new("BindableEvent")
        local u4 = nil
        local u5 = nil

        function v1.fire(a1, ...) -- Line: 12; upvalues: u4 (ref), u5 (ref), BindableEvent (val)
            u4 = {...}
            u5 = select("#", ...)

            BindableEvent:Fire()
        end

        function v1.connect(a1, a2) -- Line: 18; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            if not a2 then
                error("connect(nil)", 2)
            end

            return BindableEvent.Event:connect(function() -- Line: 20; upvalues: a2 (val), u4 (upval), u5 (upval)
                local v1 = u5
                a2(unpack(u4, 1, v1))
            end)
        end

        function v1.wait(a1) -- Line: 25; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            BindableEvent.Event:wait()
            assert(u4, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")

            return unpack(u4, 1, u5)
        end

        return v1
    end,
}