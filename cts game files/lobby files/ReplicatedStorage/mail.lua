-- Script path: game:GetService("ReplicatedStorage").mail
-- Decompile time: 9.48 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local MailRemote = ReplicatedStorage:WaitForChild("MailRemote", 10)
local MailSignal = ReplicatedStorage:WaitForChild("MailSignal", 10)
local u20 = {CRATES = {"Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical"}}
local u28 = {offset = 0, max = 100, fetching = false}
local u29 = {}
local u30 = {}
local watch = nil

local function changed() -- Line: 16; upvalues: watch (ref), u29 (val)
    watch()

    for i, v in ipairs(u29) do
        task.spawn(v)
    end
end

function watch() -- Line: 24; upvalues: u28 (val), u20 (val), changed (val)
    if u28.expiry then
        task.cancel(u28.expiry)

        u28.expiry = nil
    end

    local v1 = u20.now()
    local expires = nil
    local _ipairs = ipairs
    local list = u28.list or {}

    for i, v in _ipairs(list) do
        if v.expires and v1 < v.expires then
            if not expires or v.expires < expires then
                expires = v.expires
            end
        end
    end

    if not expires then
        return
    end

    u28.expiry = task.delay(
        expires - v1 + 0.5,
        function() -- Line: 39; upvalues: u28 (upval), changed (upval)
            u28.expiry = nil
            changed()
        end
    )
end

local function take(a1) -- Line: 45; upvalues: u28 (val), changed (val)
    if type(a1) == "table" and type(a1.list) == "table" then
        u28.list = a1.list

        if tonumber(a1.now) then
            u28.offset = a1.now - os.time()
        end

        if tonumber(a1.max) then
            u28.max = a1.max
        end

        changed()

        return true
    end

    return false
end

local function invoke(...) -- Line: 58; upvalues: MailRemote (val), RunService (val)
    if MailRemote and RunService:IsClient() then
        local success, err = pcall(MailRemote.InvokeServer, MailRemote, ...)
        return success and err or nil
    end

    return nil
end

local function find(a1) -- Line: 66; upvalues: u28 (val)
    local _ipairs = ipairs
    local list = u28.list or {}

    for i, v in _ipairs(list) do
        if v.id == a1 then
            return v
        end
    end

    return nil
end

function u20.now() -- Line: 74; upvalues: u28 (val)
    return os.time() + u28.offset
end

function u20.alive(a1, a2) -- Line: 78; upvalues: u20 (val)
    local v1 = true

    if a1.expires ~= nil then
        local expires = a1.expires
        v1 = (a2 or u20.now()) < expires
    end

    return v1
end

function u20.claimable(a1, a2) -- Line: 82; upvalues: u20 (val)
    local v1 = false

    if a1.rewards ~= nil then
        v1 = not a1.claimed and u20.alive(a1, a2)
    end

    return v1
end

function u20.loaded() -- Line: 86; upvalues: u28 (val)
    return u28.list ~= nil
end

function u20.max() -- Line: 90; upvalues: u28 (val)
    return u28.max
end

function u20.list() -- Line: 94; upvalues: u20 (val), u28 (val)
    local v1 = u20.now()
    local v2 = {}
    local _ipairs = ipairs
    local list = u28.list or {}

    for i, v in _ipairs(list) do
        if u20.alive(v, v1) then
            table.insert(v2, v)
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 102
            if a1.star ~= a2.star then
                return a1.star
            end

            if a1.sent ~= a2.sent then
                return a2.sent < a1.sent
            end

            return a1.id < a2.id
        end
    )

    return v2
end

function u20.unread() -- Line: 112; upvalues: u20 (val), u28 (val)
    local v1 = u20.now()
    local v2 = 0
    local _ipairs = ipairs
    local list = u28.list or {}

    for i, v in _ipairs(list) do
        if u20.alive(v, v1) then
            if not v.read or u20.claimable(v, v1) then
                v2 = v2 + 1
            end
        end
    end

    return v2
end

function u20.claimablecount() -- Line: 123; upvalues: u20 (val), u28 (val)
    local v1 = u20.now()
    local v2 = 0
    local _ipairs = ipairs
    local list = u28.list or {}

    for i, v in _ipairs(list) do
        if u20.claimable(v, v1) then
            v2 = v2 + 1
        end
    end

    return v2
end

function u20.fetch() -- Line: 134; upvalues: MailRemote (val), RunService (val), u28 (val), invoke (val), take (val)
    if MailRemote and RunService:IsClient() then
        if u28.fetching then
            while u28.fetching do
                task.wait()
            end

            return u28.list ~= nil
        end

        u28.fetching = true

        for i = 1, 5 do
            if type((invoke("get"))) == "table" then
                break
            end

            task.wait(i)
        end

        u28.fetching = false

        return (take(nil))
    end

    return false
end

function u20.read(a1) -- Line: 162; upvalues: find (val), changed (val), invoke (val)
    local v1 = find(a1)

    if v1 and not v1.read then
        v1.read = true
        changed()
        task.spawn(invoke, "read", a1)
    end
end

function u20.star(a1, a2) -- Line: 172; upvalues: find (val), changed (val), invoke (val)
    local v1 = find(a1)

    if not v1 then
        return
    end

    v1.star = a2 == true
    changed()
    task.spawn(invoke, "star", a1, v1.star)
end

local function act(...) -- Line: 182; upvalues: invoke (val), take (val)
    local v1 = invoke(...)

    if type(v1) == "table" then
        take(v1)
    end

    return v1
end

function u20.claim(a1) -- Line: 190; upvalues: act (val)
    return act("claim", a1)
end

function u20.claimall() -- Line: 194; upvalues: act (val)
    return act("claimall")
end

function u20.delete(a1) -- Line: 198; upvalues: act (val)
    return act("delete", a1)
end

function u20.deleteread() -- Line: 202; upvalues: act (val)
    return act("deleteread")
end

function u20.onchanged(a1) -- Line: 206; upvalues: u29 (val)
    table.insert(u29, a1)
end

function u20.onarrival(a1) -- Line: 210; upvalues: u30 (val)
    table.insert(u30, a1)
end

if MailSignal and RunService:IsClient() then
    MailSignal.OnClientEvent:Connect(function(a1, a2) -- Line: 215; upvalues: u20 (val), u30 (val)
        if a1 ~= "new" then
            return
        end

        task.spawn(function() -- Line: 218; upvalues: u20 (upval), u30 (upval), a2 (val)
            u20.fetch()

            for i, v in ipairs(u30) do
                task.spawn(v, a2)
            end
        end)
    end)
end

return u20