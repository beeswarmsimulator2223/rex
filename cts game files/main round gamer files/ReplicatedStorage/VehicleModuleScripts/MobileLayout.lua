-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.MobileLayout
-- Decompile time: 41.56 ms

local deepCopy
local u0 = {}
local ReplicatedStorage = game:GetService("ReplicatedStorage")
u0.MAX_EXTRA_BUTTONS = 2
u0.MIN_BUTTONS = 1
u0.MAX_DETACHED = 24
u0.TILE_SIZE = 0.12
u0.MIN_SIZE = 0.04
u0.MAX_SIZE = 0.3
u0.ACTIONS = {
    {
        id = "fireMain",
        label = "Main Gun",
        image = "rbxassetid://9478614560",
        defaultSize = 0.175,
        default = {x = 0.9, y = 0.72},
    },
    {
        id = "zoom",
        label = "Zoom",
        image = "rbxassetid://10766614758",
        defaultSize = 0.105,
        default = {x = 0.93, y = 0.5},
    },
    {
        id = "fireSecondary",
        label = "Secondary",
        image = "rbxassetid://14211632428",
        defaultSize = 0.0875,
        default = {x = 0.86, y = 0.5},
    },
    {
        id = "fireMissile",
        label = "Missile",
        image = "rbxassetid://13518375921",
        defaultSize = 0.0875,
        default = {x = 0.84, y = 0.63},
    },
}
local u21 = {}

for i, j in u0.ACTIONS do
    u21[j.id] = j
end

u0.ACTION_BY_ID = u21

function u0.computeDeviceKey() -- Line: 35
    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or Vector2.new(0, 0)
    local v1 = math.round(ViewportSize.X)
    local v2 = math.round(ViewportSize.Y)

    if v1 < v2 then
        local v3 = v2
        v2 = v1
        v1 = v3
    end

    return string.format("%dx%d", v1, v2)
end

function deepCopy(a1) -- Line: 45; upvalues: deepCopy (val)
    if type(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        v1[i] = (deepCopy(j))
    end

    return v1
end

u0.deepCopy = deepCopy

function u0.defaultLayout() -- Line: 57; upvalues: u0 (val), u21 (val)
    local v1 = {}

    for i, j in u0.ACTIONS do
        table.insert(
            v1,
            {
                kind = "default",
                anchorX = 0.5,
                anchorY = 0.5,
                action = j.id,
                x = j.default.x,
                y = j.default.y,
                size = j.defaultSize,
            }
        )
    end

    local fireMain = u21.fireMain
    table.insert(
        v1,
        {
            action = "fireMain",
            kind = "extra",
            anchorX = 0.5,
            anchorY = 0.5,
            x = 1 - fireMain.default.x,
            y = fireMain.default.y,
            size = fireMain.defaultSize,
        }
    )

    return {version = 1, buttons = v1, detached = {}}
end

local function clampNumber(a1, a2, a3, a4) -- Line: 83
    local v1 = tonumber(a1)

    if v1 and v1 == v1 then
        return (math.clamp(v1, a2, a3))
    end

    return a4
end

function u0.sanitizeDetached(a1) -- Line: 91; upvalues: u0 (val)
    local TILE_SIZE, size, v1, v2
    local v3 = {}

    if type(a1) ~= "table" then
        return v3
    end

    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        if u0.MAX_DETACHED <= #v3 then
            break
        end

        if type(j) == "table"
            and type(j.tile) == "string"
            and #j.tile > 0
            and #j.tile <= 48
            and not v4[j.tile] then
            v4[j.tile] = true
            v1 = {tile = j.tile}
            v2 = tonumber(j.x)
            v1.x = if not v2 then 0.5 else if v2 == v2 then math.clamp(v2, 0, 1) else 0.5
            v2 = tonumber(j.y)
            v1.y = if not v2 then 0.5 else if v2 == v2 then math.clamp(v2, 0, 1) else 0.5
            size = j.size
            TILE_SIZE = u0.TILE_SIZE
            v2 = tonumber(size)
            v1.size = if not v2 then
                TILE_SIZE
            else
                if v2 == v2 then math.clamp(v2, 0.04, 0.3) else TILE_SIZE
            v2 = tonumber(j.anchorX)
            v1.anchorX = if not v2 then 0.5 else if v2 == v2 then math.clamp(v2, 0, 1) else 0.5
            v2 = tonumber(j.anchorY)
            v1.anchorY = if not v2 then 0.5 else if v2 == v2 then math.clamp(v2, 0, 1) else 0.5

            table.insert(v3, v1)
        end
    end

    return v3
end

function u0.detachedMap(a1) -- Line: 116
    local v1 = {}

    if type(a1) == "table" and type(a1.detached) == "table" then
        for i, j in a1.detached do
            if type(j) == "table" and type(j.tile) == "string" then
                v1[j.tile] = j
            end
        end
    end

    return v1
end

function u0.sanitize(a1) -- Line: 128; upvalues: u0 (val), u21 (val)
    if type(a1) == "table" and type(a1.buttons) == "table" then
        local v1
        local v2 = 1 + u0.MAX_EXTRA_BUTTONS
        local v3 = {version = 1, buttons = {}, detached = u0.sanitizeDetached(a1.detached)}
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a1.buttons, v5, v6 do
            if type(j) == "table" and u21[j.action] then
                v1 = v4[j.action] or 0

                if v1 < v2 then
                    v4[j.action] = v1 + 1
                    table.insert(
                        v3.buttons,
                        {
                            action = j.action,
                            kind = if v1 ~= 0 then "extra" else "default",
                            x = math.clamp(tonumber(j.x) or 0.5, 0, 1),
                            y = math.clamp(tonumber(j.y) or 0.5, 0, 1),
                            size = math.clamp(tonumber(j.size) or u21[j.action].defaultSize, 0.04, 0.3),
                            anchorX = math.clamp(tonumber(j.anchorX) or 0.5, 0, 1),
                            anchorY = math.clamp(tonumber(j.anchorY) or 0.5, 0, 1),
                        }
                    )
                end
            end
        end

        for k, n in u0.ACTIONS do
            if (v4[n.id] or 0) == 0 then
                table.insert(
                    v3.buttons,
                    {
                        kind = "default",
                        anchorX = 0.5,
                        anchorY = 0.5,
                        action = n.id,
                        x = n.default.x,
                        y = n.default.y,
                        size = n.defaultSize,
                    }
                )
            end
        end

        return v3
    end

    return nil
end

local u41 = nil
local u42 = false
local u43 = false
local BindableEvent = Instance.new("BindableEvent")

local function getRemote(a1) -- Line: 171; upvalues: ReplicatedStorage (val)
    local MobileLayoutRemote = ReplicatedStorage:FindFirstChild("MobileLayoutRemote")

    if MobileLayoutRemote then
        return MobileLayoutRemote
    end

    return ReplicatedStorage:WaitForChild("MobileLayoutRemote", a1 or 5)
end

local function invokeWithTimeout(a1, a2, ...) -- Line: 179
    local u4 = table.pack(...)
    local u5 = false
    local u6 = false
    local u7 = nil

    task.spawn(function() -- Line: 182; upvalues: u6 (ref), u7 (ref), a1 (val), u4 (val), u5 (ref)
        local success, err = pcall(function() -- Line: 183; upvalues: a1 (upval), u4 (upval)
            return a1:InvokeServer((table.unpack(u4, 1, u4.n)))
        end)
        u6 = success
        u7 = err
        u5 = true
    end)

    local v1 = 0

    while not u5 do
        if not (v1 < a2) then
            break
        end

        v1 = v1 + task.wait()
    end

    if not u5 then
        return false, nil
    end

    return u6, u7
end

local function doLoad() -- Line: 198; upvalues: ReplicatedStorage (val), u41 (ref), invokeWithTimeout (val), u0 (val)
    local v1
    local MobileLayoutRemote = ReplicatedStorage:FindFirstChild("MobileLayoutRemote")

    if not (if not MobileLayoutRemote then
        ReplicatedStorage:WaitForChild("MobileLayoutRemote", 5)
    else
        MobileLayoutRemote) then
        u41 = {}
        return
    end

    local v2, v3 = invokeWithTimeout(v1, 10, "get")

    if v2 and type(v3) == "table" then
        u41 = {}

        for i, j in v3 do
            v1 = u0.sanitize(j)

            if v1 then
                u41[i] = v1
            end
        end

        return
    end

    u41 = {}
end

local function ensureLoaded() -- Line: 219; upvalues: u42 (ref), u43 (ref), BindableEvent (val), doLoad (val)
    if u42 then
        return
    end

    if u43 then
        BindableEvent.Event:Wait()
        return
    end

    u43 = true
    doLoad()

    u42 = true
    u43 = false

    BindableEvent:Fire()
end

u0.ensureLoaded = ensureLoaded

function u0.getLayout()
    -- Line: 235
    -- upvalues: u42 (ref), u43 (ref), BindableEvent (val), doLoad (val), u41 (ref), u0 (val)
    if not u42 then
        if not u43 then
            u43 = true
            doLoad()

            u42 = true
            u43 = false

            BindableEvent:Fire()
        else
            BindableEvent.Event:Wait()
        end
    end

    if not u41 then
        return nil
    end

    return u41[u0.computeDeviceKey()]
end

function u0.getEditableLayout() -- Line: 243; upvalues: u0 (val), deepCopy (val)
    local v1 = u0.getLayout()

    if v1 then
        return (deepCopy(v1))
    end

    return u0.defaultLayout()
end

function u0.getEditableLayoutSync() -- Line: 251; upvalues: u41 (ref), u0 (val), deepCopy (val)
    if u41 then
        local v1 = u41[u0.computeDeviceKey()]

        if v1 then
            return (deepCopy(v1))
        end
    end

    return u0.defaultLayout()
end

function u0.save(a1)
    -- Line: 261
    -- upvalues: u0 (val), ReplicatedStorage (val), invokeWithTimeout (val), u41 (ref), u42 (ref)
    local v1
    local v2 = u0.sanitize(a1)

    if not v2 then
        return false, "invalid layout"
    end

    local MobileLayoutRemote = ReplicatedStorage:FindFirstChild("MobileLayoutRemote")

    if not (if not MobileLayoutRemote then
        ReplicatedStorage:WaitForChild("MobileLayoutRemote", 5)
    else
        MobileLayoutRemote) then
        return false, "no remote"
    end

    local v3 = u0.computeDeviceKey()
    local v4, v5 = invokeWithTimeout(v1, 10, "save", v3, v2)

    if v4 and v5 then
        u41 = u41 or {}
        u41[v3] = v2
        u42 = true

        return true
    end

    return false, v4 and tostring(v5) or "no server (add MobileLayoutServer)"
end

function u0.instancesFor(a1) -- Line: 281; upvalues: u0 (val)
    local v1 = u0.getLayout()

    if v1 and type(v1.buttons) == "table" then
        local v2 = {}

        for i, j in v1.buttons do
            if j.action == a1 then
                table.insert(v2, j)
            end
        end

        return v2
    end

    return nil
end

function u0.markSupported(a1, a2) -- Line: 295
    local mobileSupported = shared.mobileSupported

    if type(mobileSupported) ~= "table" or mobileSupported.chassis ~= a1 then
        mobileSupported = {chassis = a1}
        shared.mobileSupported = mobileSupported
    end

    mobileSupported[a2] = true
end

function u0.isSupported(a1) -- Line: 304
    local mobileSupported = shared.mobileSupported

    if type(mobileSupported) == "table" and mobileSupported[a1] then
        local LocalPlayer = game:GetService("Players").LocalPlayer
        local Vehicles = workspace:FindFirstChild("Vehicles")
        local v1 = Vehicles
            and Vehicles:FindFirstChild(LocalPlayer:GetAttribute("CrewChassis") or "Chassis" .. LocalPlayer.Name)
        local v2 = false

        if v1 ~= nil then
            v2 = mobileSupported.chassis == v1
        end

        return v2
    end

    return false
end

function u0.ensureContainer(a1) -- Line: 315
    pcall(function() -- Line: 316; upvalues: a1 (val)
        local PlayerGui = a1:FindFirstChild("PlayerGui") or a1:WaitForChild("PlayerGui", 5)
        local ownNotif = PlayerGui
            and (PlayerGui:FindFirstChild("ownNotif") or PlayerGui:WaitForChild("ownNotif", 5))

        if ownNotif then
            ownNotif:WaitForChild("ModuleTextContainer", 5)
        end
    end)
end

function u0.applyGeometry(a1, a2, a3) -- Line: 325
    if a1 and a2 then
        a1.SizeConstraint = Enum.SizeConstraint.RelativeYY
        a1.AnchorPoint = Vector2.new(a2.anchorX or 0.5, a2.anchorY or 0.5)
        a1.Position = UDim2.fromScale(a2.x or 0.5, a2.y or 0.5)
        a1.Size = UDim2.fromScale(a2.size or 0.1, a2.size or 0.1)

        if a3 and a3 > 1 then
            a1.Name = a1.Name .. tostring(a3)
        end
    end
end

if game:GetService("RunService"):IsClient() then
    task.spawn(ensureLoaded)
end

return u0