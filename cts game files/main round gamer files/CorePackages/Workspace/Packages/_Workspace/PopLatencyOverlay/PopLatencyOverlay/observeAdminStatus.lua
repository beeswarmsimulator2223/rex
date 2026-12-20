-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PopLatencyOverlay.PopLatencyOverlay.observeAdminStatus
-- Decompile time: 5.79 ms

return function(a1, a2, a3) -- Line: 3
    local refresh
    local u3 = 0
    local u28 = nil
    local u5 = nil
    local u6 = nil
    local u7 = nil
    local u8 = nil

    local function disconnectUserIdConnection() -- Line: 11; upvalues: u28 (ref)
        if u28 then
            u28:Disconnect()

            u28 = nil
        end
    end

    function refresh()
        -- Line: 18
        -- upvalues: u3 (ref), u8 (ref), u5 (ref), u6 (ref), u7 (ref), u28 (ref), a1 (val), refresh (val), a3 (val)
        u3 = u3 + 1
        u8 = nil
        u5 = nil
        u6 = nil
        u7 = nil

        if u28 then
            u28:Disconnect()

            u28 = nil
        end

        local LocalPlayer = a1.LocalPlayer

        if LocalPlayer then
            u28 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(refresh)
        end

        a3()
    end

    local u19 = (a1:GetPropertyChangedSignal("LocalPlayer")):Connect(refresh)
    u3 = u3 + 1
    u8 = nil
    u5 = nil
    u6 = nil
    u7 = nil

    if u28 then
        u28:Disconnect()

        u28 = nil
    end

    local LocalPlayer = a1.LocalPlayer

    if LocalPlayer then
        u28 = (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(refresh)
    end

    a3()

    return function() -- Line: 33; upvalues: a1 (val), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u3 (ref), a2 (val)
        local LocalPlayer = a1.LocalPlayer

        if LocalPlayer and not (LocalPlayer.UserId <= 0) then
            local UserId = LocalPlayer.UserId

            if u5 == LocalPlayer and u6 == UserId and u7 ~= nil then
                return u7
            end

            if u8 == u3 then
                return false
            end

            local v1 = u3
            u8 = v1
            local success, err = pcall(function() -- Line: 48; upvalues: a2 (upval), UserId (val)
                return a2(UserId)
            end)

            if u8 == v1 then
                u8 = nil
            end

            if v1 == u3 and a1.LocalPlayer == LocalPlayer and LocalPlayer.UserId == UserId then
                if not success then
                    return false
                end

                u5 = LocalPlayer
                u6 = UserId
                u7 = err == true

                return u7
            end

            return false
        end

        return false
    end,
        function() -- Line: 73; upvalues: u3 (ref), u28 (ref), u19 (val)
            u3 = u3 + 1

            if u28 then
                u28:Disconnect()

                u28 = nil
            end

            u19:Disconnect()
        end
end