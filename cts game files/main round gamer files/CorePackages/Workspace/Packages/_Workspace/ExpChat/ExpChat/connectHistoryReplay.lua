-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.connectHistoryReplay
-- Decompile time: 2.85 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local isHistoricalMessage = require(ExpChat.isHistoricalMessage)

local function connectCoreMessageReceived(a1, a2) -- Line: 12; types: a2: function
    local success, err = pcall(function() -- Line: 13; upvalues: a1 (val)
        return a1.CoreMessageReceived
    end)

    if success and err then
        err:Connect(a2)
        return true
    end

    return false
end

return function(a1, a2)
    -- Line: 24
    -- upvalues: TextChatService (val), isHistoricalMessage (val)
    -- types: a1: function, a2: table?
    local defer, service, v1

    if not a2 then
        service = TextChatService
    else
        service = a2.service

        if not service then
            service = TextChatService
        end
    end

    if not a2 then
        function defer(a1) -- Line: 26
            task.defer(a1)
        end
    else
        defer = a2.defer

        if not defer then
            function defer(a1) -- Line: 26
                task.defer(a1)
            end
        end
    end

    local u8 = {}
    local u9 = false

    local function flush() -- Line: 33; upvalues: u9 (ref), u8 (ref), a1 (val)
        u9 = false
        local v1 = u8
        u8 = {}

        a1(v1)
    end

    local success, err = pcall(function() -- Line: 13; upvalues: service (val)
        return service.CoreMessageReceived
    end)

    if not success then
        v1 = false
    elseif err then
        err:Connect(function(a1)
            -- Line: 40
            -- upvalues: isHistoricalMessage (upval), u8 (ref), u9 (ref), defer (val), flush (val)
            -- types: a1: userdata
            if isHistoricalMessage(a1) and a1.TextSource ~= nil then
                table.insert(u8, a1)

                if not u9 then
                    u9 = true
                    defer(flush)
                end
            end
        end)

        v1 = true
    else
        v1 = false
    end

    if v1 then
        pcall(function() -- Line: 53; upvalues: service (val)
            service:ChatIsLoaded()
        end)
    end
end