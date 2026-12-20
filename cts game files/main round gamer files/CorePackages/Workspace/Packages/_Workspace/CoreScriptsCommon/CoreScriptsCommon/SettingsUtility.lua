-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsCommon.CoreScriptsCommon.SettingsUtility
-- Decompile time: 1.98 ms

return {
    CreateSignal = function() -- Line: 2
        local v1 = {}
        local BindableEvent = Instance.new("BindableEvent")
        local u4 = nil
        local u5 = nil

        function v1.fire(a1, ...) -- Line: 10; upvalues: u4 (ref), u5 (ref), BindableEvent (val)
            u4 = {...}
            u5 = select("#", ...)

            BindableEvent:Fire()
        end

        function v1.connect(a1, a2) -- Line: 16; upvalues: BindableEvent (val), u4 (ref), u5 (ref)
            if not a2 then
                error("connect(nil)", 2)
            end

            return BindableEvent.Event:Connect(function() -- Line: 20; upvalues: a2 (val), u4 (upval), u5 (upval)
                local v1 = u5
                a2(unpack(u4, 1, v1))
            end)
        end

        return v1
    end,
}