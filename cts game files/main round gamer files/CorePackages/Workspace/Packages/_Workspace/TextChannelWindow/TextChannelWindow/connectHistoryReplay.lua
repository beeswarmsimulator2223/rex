-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.connectHistoryReplay
-- Decompile time: 2.16 ms

local TextChatService = game:GetService("TextChatService")
return function(a1, a2) -- Line: 10; upvalues: TextChatService (val); types: a1: function, a2: table?
    local defer, service

    if not a2 then
        service = TextChatService
    else
        service = a2.service

        if not service then
            service = TextChatService
        end
    end

    if not a2 then
        function defer(a1) -- Line: 12
            task.defer(a1)
        end
    else
        defer = a2.defer

        if not defer then
            function defer(a1) -- Line: 12
                task.defer(a1)
            end
        end
    end

    local success, err = pcall(function() -- Line: 16; upvalues: service (val)
        return service.CoreMessageReceived
    end)

    if success and err then
        local u15 = {}
        local u16 = false

        local function flush() -- Line: 26; upvalues: u16 (ref), u15 (ref), a1 (val)
            u16 = false
            local v1 = u15
            u15 = {}

            a1(v1)
        end

        err:Connect(function(a1)
            -- Line: 33
            -- upvalues: u15 (ref), u16 (ref), defer (val), flush (val)
            -- types: a1: userdata
            if a1.IsHistorical == true and a1.TextSource ~= nil then
                table.insert(u15, a1)

                if not u16 then
                    u16 = true
                    defer(flush)
                end
            end
        end)

        pcall(function() -- Line: 45; upvalues: service (val)
            service:ChatIsLoaded()
        end)
    end
end