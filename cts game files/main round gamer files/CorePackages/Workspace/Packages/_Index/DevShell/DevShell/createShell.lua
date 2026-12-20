-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DevShell.DevShell.createShell
-- Decompile time: 10.30 ms

local HttpService = game:GetService("HttpService")

local function toError(a1) -- Line: 53
    if typeof(a1) == "table" and typeof(a1.message) == "string" then
        local v1 = {}

        for i, j in a1 do
            if typeof(i) == "string" then
                v1[i] = j
            end
        end

        return v1
    end

    return {message = debug.traceback((tostring(a1)))}
end

return function(a1) -- Line: 66; upvalues: HttpService (val), toError (val); types: a1: table
    local u2 = a1.reconnectInterval or 2
    local webSocketService = a1.webSocketService
    local u4 = {}
    local u5 = {}
    local u6 = {}
    local u7 = nil
    local u8 = false
    local u9 = false
    local u10 = {}

    local function methodNames() -- Line: 79; upvalues: u4 (val)
        local v1 = {}

        for i in u4 do
            table.insert(v1, i)
        end

        table.sort(v1)

        return v1
    end

    function u10.hello() -- Line: 88; upvalues: u6 (val), u4 (val)
        local v1 = {contexts = table.clone(u6)}
        local v2 = {}

        for i in u4 do
            table.insert(v2, i)
        end

        table.sort(v2)

        v1.methods = v2

        return v1
    end

    local function sendHello() -- Line: 92; upvalues: u7 (ref), HttpService (upval), u10 (val)
        local u0 = u7

        if u0 == nil then
            return
        end

        pcall(function() -- Line: 97; upvalues: u0 (val), HttpService (upval), u10 (upval)
            u0:Send(
                (HttpService:JSONEncode({jsonrpc = "2.0", method = "shell.hello", params = u10.hello()}))
            )
        end)
    end

    u4["shell.methods"] = function() -- Line: 102; upvalues: u10 (val)
        return u10.hello()
    end

    function u10.registerMethods(a1, a2)
        -- Line: 106
        -- upvalues: u5 (val), u4 (val), u7 (ref), HttpService (upval), u10 (val)
        -- types: a1: string, a2: table
        local unregister, v1

        if a1 == "" or string.find(a1, ".", 1, true) then
            error(("DevShell: namespace \"%*\" must be non-empty and contain no \".\""):format(a1), 2)
        end

        if a1 == "shell" then
            error("DevShell: namespace \"shell\" is reserved", 2)
        end

        local v2 = u5[a1] and u5[a1][a2]

        if v2 then
            return v2
        end

        local u97 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a2, v3, v4 do
            v1 = ("%*.%*"):format(a1, i)

            if u4[v1] ~= nil then
                error(("DevShell: method \"%*\" is already registered"):format(v1), 2)
            end

            u97[v1] = j
        end

        for k, n in u97 do
            u4[k] = n
        end

        local u55 = u7

        if u55 ~= nil then
            pcall(function() -- Line: 97; upvalues: u55 (val), HttpService (upval), u10 (upval)
                u55:Send(
                    (HttpService:JSONEncode({jsonrpc = "2.0", method = "shell.hello", params = u10.hello()}))
                )
            end)
        end

        function unregister()
            -- Line: 130
            -- upvalues: u97 (ref), u4 (upval), u5 (upval), a1 (val), a2 (val), unregister (val), u7 (upval)
            -- upvalues: HttpService (upval), u10 (upval)
            for i, j in u97 do
                if u4[i] == j then
                    u4[i] = nil
                end
            end

            u97 = {}
            local v1 = u5[a1]

            if v1 and v1[a2] == unregister then
                v1[a2] = nil
            end

            local u19 = u7

            if u19 == nil then
                return
            end

            pcall(function() -- Line: 97; upvalues: u19 (val), HttpService (upval), u10 (upval)
                u19:Send(
                    (HttpService:JSONEncode({jsonrpc = "2.0", method = "shell.hello", params = u10.hello()}))
                )
            end)
        end

        v3 = u5
        v4 = u5[a1] or {}
        v3[a1] = v4
        u5[a1][a2] = unregister

        return unregister
    end

    function u10.handleRequest(a1) -- Line: 148; upvalues: u4 (val), toError (upval)
        local v1 = typeof(a1) == "table"
        local v2 = {
            id = if not v1 then nil else a1.id,
            jsonrpc = if not v1 then nil else a1.jsonrpc,
        }

        if v1 and typeof(a1.method) == "string" then
            local u39 = u4[a1.method]

            if u39 == nil and not string.find(a1.method, ".", 1, true) then
                u39 = u4[("memory.%*"):format(a1.method)]
            end

            if u39 == nil then
                v2.error = {message = string.format("Unknown method \"%s\"", a1.method)}
                return v2
            end

            local v3 = toError
            local success, result = xpcall(
                function() -- Line: 171; upvalues: u39 (ref), a1 (val)
                    return u39(a1.params)
                end,
                v3
            )

            if not success then
                v2.error = result
            else
                v2.result = result
            end

            return v2
        end

        v2.error = {message = "Invalid JSON-RPC request"}

        return v2
    end

    function u10.isConnected() -- Line: 182; upvalues: u7 (ref)
        return u7 ~= nil
    end

    local connectWithRetry = nil

    local function tryConnect()
        -- Line: 188
        -- upvalues: u7 (ref), webSocketService (ref), a1 (val), u8 (ref), u2 (val), connectWithRetry (ref)
        -- upvalues: HttpService (upval), u10 (val)
        if u7 ~= nil then
            return true
        end

        local u2_2 = webSocketService

        if u2_2 == nil then
            return false
        end

        local success, err = pcall(function() -- Line: 197; upvalues: u2_2 (val), a1 (upval)
            return u2_2:CreateClient(a1.host)
        end)

        if success and err then
            u7 = err
            err.Closed:Connect(function()
                -- Line: 205
                -- upvalues: u7 (upval), err (val), u8 (upval), u2 (upval), connectWithRetry (upval)
                if u7 ~= err then
                    return
                end

                u7 = nil

                if not u8 then
                    return
                end

                task.delay(u2, connectWithRetry)
            end)

            err.MessageReceived:Connect(function(a1)
                -- Line: 218
                -- upvalues: HttpService (upval), err (val), u10 (upval)
                -- types: a1: string
                pcall(function() -- Line: 219; upvalues: HttpService (upval), a1 (val), err (upval), u10 (upval)
                    local v1 = HttpService:JSONDecode(a1)

                    if typeof(v1) == "table" and v1.id == nil then
                        return
                    end

                    err:Send((HttpService:JSONEncode((u10.handleRequest(v1)))))
                end)
            end)

            local u18 = u7

            if u18 ~= nil then
                pcall(function() -- Line: 97; upvalues: u18 (val), HttpService (upval), u10 (upval)
                    u18:Send(
                        (HttpService:JSONEncode({jsonrpc = "2.0", method = "shell.hello", params = u10.hello()}))
                    )
                end)
            end

            return true
        end

        return false
    end

    function connectWithRetry() -- Line: 232; upvalues: u9 (ref), u8 (ref), u7 (ref), tryConnect (val), u2 (val)
        if not u9 and u8 then
            u9 = true
            task.spawn(function()
                -- Line: 237
                -- upvalues: u8 (upval), u7 (upval), tryConnect (upval), u2 (upval), u9 (upval)
                while u8 do
                    if u7 ~= nil or tryConnect() then
                        break
                    end

                    task.wait(u2)
                end

                u9 = false
            end)
        end
    end

    function u10.start(a1_2)
        -- Line: 249
        -- upvalues: u6 (val), u7 (ref), HttpService (upval), u10 (val), u8 (ref), a1 (val), webSocketService (ref)
        -- upvalues: connectWithRetry (ref)
        -- types: a1_2: table
        if not table.find(u6, a1_2.context) then
            table.insert(u6, a1_2.context)

            local u9 = u7

            if u9 ~= nil then
                pcall(function() -- Line: 97; upvalues: u9 (val), HttpService (upval), u10 (upval)
                    u9:Send(
                        (HttpService:JSONEncode({jsonrpc = "2.0", method = "shell.hello", params = u10.hello()}))
                    )
                end)
            end
        end

        if not u8 and a1.enabled then
            if webSocketService ~= nil then
                u8 = true
                connectWithRetry()

                return
            end

            local success_2, err = pcall(function() -- Line: 258
                return game:GetService("WebSocketService")
            end)

            if success_2 and err ~= nil then
                webSocketService = err
                u8 = true

                connectWithRetry()
            end
        end
    end

    function u10.stop() -- Line: 270; upvalues: u8 (ref), u7 (ref)
        u8 = false
        local u1 = u7
        u7 = nil

        if u1 then
            pcall(function() -- Line: 275; upvalues: u1 (val)
                u1:Close()
            end)
        end
    end

    return u10
end