-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.AppChatData.Ports.createRealtimePort
-- Decompile time: 1.33 ms

return function(a1) -- Line: 14; types: a1: function
    local u1 = nil

    local function getReceiver() -- Line: 17; upvalues: u1 (ref), a1 (val)
        local v1 = u1

        if v1 ~= nil then
            return v1
        end

        local v2 = a1()
        u1 = v2

        return v2
    end

    return {
        observe = function(a1_2, a2) -- Line: 27; upvalues: u1 (ref), a1 (val); types: a1_2: string, a2: function
            local v1
            local v2 = u1

            if v2 == nil then
                local v3 = a1()
                u1 = v3
                v1 = v3
            else
                v1 = v2
            end

            local u14 = v1:observeEvent(a1_2, a2)

            return function() -- Line: 29; upvalues: u14 (val)
                u14:disconnect()
            end
        end,
    }
end