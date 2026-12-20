-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.cache
-- Decompile time: 7.43 ms

local MessagingService = game:GetService("MessagingService")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")
local json = require(script.Parent.json)
local u22 = RunService:IsStudio()

local function dlog(...) -- Line: 10
    print("[http]", ...)
end

local u24 = {settings = {}, max_size = (1 / 0), data = {}}

function u24.update_settings(a1, a2) -- Line: 22; upvalues: u24 (val)
    local v1
    local v2 = not (type(a1) ~= "table") and a1 or {a1}
    local v3 = 0

    while v3 < #v2 do
        v3 = v3 + 1
        v1 = v2[v3]

        if v1:sub(1, 7) == "http://" then
            v2[v3] = (v1:sub(8))
            v1 = v2[v3]
        elseif v1:sub(1, 8) == "https://" then
            v2[v3] = (v1:sub(9))
            v1 = v2[v3]
        end

        if v1:sub(1, 2) == "*." then
            table.insert(v2, (v1:sub(3)))
        end

        if not v1:find("/") then
            table.insert(v2, v1 .. "/")
            table.insert(v2, v1 .. "/*")
        end
    end

    for i, v in ipairs(v2) do
        u24.settings[v] = a2

        if a2.cache_locally == false and not a2.cache_globally then
            u24.settings[v] = nil
        end
    end
end

function u24.cache_locally(a1, a2) -- Line: 59; upvalues: u24 (val)
    local v1 = a2 or {}
    v1.cache_globally = false

    u24.update_settings(a1, v1)
end

function u24.cache_globally(a1, a2) -- Line: 66; upvalues: u24 (val)
    local v1 = a2 or {}
    v1.cache_globally = true

    u24.update_settings(a1, v1)
end

function u24.should_cache(a1) -- Line: 77; upvalues: u24 (val)
    local v1 = a1:split("?")[1]

    for k, v in pairs(u24.settings) do
        if v1:match(".*://" .. (k:gsub("%*", ".*"))) then
            return k
        end
    end

    return false
end

function u24.is_cached(a1, a2) -- Line: 91; upvalues: u24 (val)
    local v1 = u24.should_cache(a1)
    local v2 = u24.settings[v1]

    if not v1 then
        return false
    end

    if u24.data[a2] ~= nil then
        if v2.expires and v2.expires < tick() - u24.data[a2].timestamp then
            return false
        end

        return true
    end

    if not u24.settings[v1].cache_globally then
        return false
    end

    if u24.global_cache_index[a2] then
        return true
    end

    return false
end

u24.global_cache_index = {}
local u34 = {}
local success, err = pcall(function() -- Line: 127; upvalues: DataStoreService (val)
    return DataStoreService:GetDataStore("HttpRequestsCache")
end)

if success then
    local success_2, err_2 = pcall(function() -- Line: 132; upvalues: err (val)
        return err:GetAsync("index") or {}
    end)

    if success_2 then
        u24.global_cache_index = err_2
        u24.global_cache_update_interval = 20

        coroutine.wrap(function()
            -- Line: 140
            -- upvalues: u24 (val), u34 (ref), err (val), dlog (val), u22 (val), MessagingService (val), json (val)
            while wait(u24.global_cache_update_interval) do
                pcall(function()
                    -- Line: 142
                    -- upvalues: u34 (upval), err (upval), dlog (upval), u24 (upval), u22 (upval)
                    -- upvalues: MessagingService (upval), json (upval)
                    local v1 = 0

                    for k, v in pairs(u34) do
                        err:SetAsync(k, v)

                        v1 = v1 + 1
                    end

                    if v1 > 0 then
                        dlog(("pushing %s requests to global cache index"):format(v1))
                    end

                    local u22_2 = {}
                    err:UpdateAsync(
                        "index",
                        function(a1) -- Line: 155; upvalues: u34 (upval), u22_2 (val), u24 (upval)
                            local v1 = a1 or {}

                            for k, v in pairs(u34) do
                                table.insert(u22_2, k)

                                v1[k] = true
                                u24.global_cache_index[k] = true
                            end

                            return v1
                        end
                    )

                    if not u22 then
                        MessagingService:PublishAsync("RequestsCacheIndex", (json.enc(u22_2)))
                    end

                    u34 = {}
                end)
            end
        end)()

        if not u22 then
            MessagingService:SubscribeAsync(
                "RequestsCacheIndex",
                function(a1) -- Line: 177; upvalues: json (val), u24 (val)
                    for i, v in ipairs((json.dec(a1.Data))) do
                        u24.global_cache_index[v] = true
                    end
                end
            )
        end
    end
end

function u24.get_expire(a1) -- Line: 192; upvalues: u24 (val)
    return u24.settings[(u24.should_cache(a1))].expires or (1 / 0)
end

function u24.get_cached(a1, a2) -- Line: 198; upvalues: u24 (val), success (val), dlog (val), err (val)
    local v1 = u24.should_cache(a1)
    local v2 = u24.data[a2]

    if v2 then
        return v2, "local"
    end

    if success and u24.settings[v1].cache_globally then
        dlog("accessing datastore cache for", a2)
        return (err:GetAsync(a2)), "global"
    end
end

function u24.update_cache(a1, a2, a3) -- Line: 214; upvalues: u24 (val), success (val), dlog (val), u34 (ref)
    print(("[http] %s added to cache"):format(a1))

    a3.timestamp = tick()
    u24.data[a2] = a3
    local v1 = u24.should_cache(a1)

    if success and u24.settings[v1].cache_globally then
        dlog("queued", a2)

        u34[a2] = a3
    end
end

return u24