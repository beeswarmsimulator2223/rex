-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.TransparencyTweener
-- Decompile time: 6.53 ms

local v1
local v2 = {}
local RunService = game:GetService("RunService")
local Parent = script.Parent
local u8 = {__ClassName = "TransparencyTweener"}

function u8.__tostring(a1) -- Line: 21
    return a1.__ClassName .. ": " .. a1.MemoryLocation
end

u8.__metatable = "The metatable is locked"

function u8.__index(a1, a2, a3) -- Line: 26; upvalues: u8 (val)
    if rawget(a1, a2) then
        return (rawget(a1, a2))
    end

    if rawget(u8, a2) then
        return (rawget(u8, a2))
    end

    if a2 == "Transparency" then
        return (rawget(a1, "InternalLastTweenPercentage"))
    end

    error(a2 .. " is not a valid member of " .. a1.__ClassName)
end

function u8.__newindex(a1, a2, a3) -- Line: 36
    if a2 ~= "Transparency" then
        error(a2 .. " is not a valid member of " .. a1.__ClassName)
        return
    end

    a1.InternalLastTweenPercentage = a3
    a1:SetPropertiesToTweenPercentage(a3)
end

function u8:Dump() -- Line: 49
    local v1, v2
    local v3 = tostring(self)

    for k, v in pairs(self.TweenObjects) do
        v2 = " | "

        if type(k) == "table" then
            v2 = v2 .. "{{" .. (k:Dump()) .. "}}"
        elseif type(k) == "userdata" then
            v2 = v2 .. k.Name .. "/" .. k:GetFullName()
        end

        for k2, i in pairs(v) do
            v1 = string.sub(tostring(i), 1, 4)
            v2 = v2 .. " [" .. k2 .. "=" .. v1 .. "]"
        end

        v3 = v3 .. v2
    end

    return v3
end

function u8.OutputTest(a1) -- Line: 70
    local _print_2, v1
    print("Test Output for {={" .. (a1:Dump()) .. "}=}")

    for k, v in pairs(a1.TweenObjects) do
        print("TweenObject:", k)

        for k2, i in pairs(v) do
            _print_2 = print
            v1 = string.sub(tostring(i), 1, 4)

            _print_2("\t[" .. k2 .. "=" .. v1 .. "] Actual:" .. k[k2])
        end
    end
end

function u8.RegisterTweenObjectProperty(a1, a2, a3, a4) -- Line: 80
    local v1 = a4 or a2[a3]

    if not a1.TweenObjects[a2] then
        a1.TweenObjects[a2] = {}
    end

    a1.TweenObjects[a2][a3] = v1
    a1:SetObjectPropertyToPercentValue(a2, a3, v1, a1.InternalLastTweenPercentage)
end

function u8.UnregisterTweenObject(a1, a2) -- Line: 92
    a1.TweenObjects[a2] = nil
end

function u8.SetObjectPropertyToPercentValue(a1, a2, a3, a4, a5) -- Line: 96
    a2[a3] = a4 + (1 - a4) * a5
end

function u8:SetPropertiesToTweenPercentage(a2) -- Line: 102
    for k, v in pairs(self.TweenObjects) do
        for k2, i in pairs(v) do
            v1:SetObjectPropertyToPercentValue(k, k2, i, v2)
        end
    end
end

function u8:Tween(a2, a3, a4) -- Line: 110; upvalues: RunService (val)
    if self.Tweening then
        self.QueuedTween = {a2, a3, a4}
        self.TweenIsQueued = true

        self:CancelTween()

        return
    end

    self.Tweening = true
    local InternalLastTweenPercentage = a4

    if not InternalLastTweenPercentage then
        InternalLastTweenPercentage = self.InternalLastTweenPercentage
    else
        self:SetPropertiesToTweenPercentage(InternalLastTweenPercentage)
    end

    local u21 = tick()
    local u23 = u21 + a2
    local u26 = a3 - InternalLastTweenPercentage
    local u27 = 0

    spawn(function()
        -- Line: 132
        -- upvalues: u23 (val), self (val), u27 (ref), u21 (val), a2 (val), InternalLastTweenPercentage (ref), u26 (val)
        -- upvalues: RunService (upval), a3 (val)
        local v1
        local v2 = tick()

        while v2 < u23 do
            if self.Canceled then
                break
            end

            u27 = math.min(math.max((v2 - u21) / a2, 0), 1)
            v1 = InternalLastTweenPercentage + u26 * u27
            self.InternalLastTweenPercentage = v1

            self:SetPropertiesToTweenPercentage(v1)
            RunService.RenderStepped:wait()

            v2 = tick()
        end

        if not self.Canceled then
            self.InternalLastTweenPercentage = a3
            self:SetPropertiesToTweenPercentage(a3)

            self.Tweening = false

            return
        end

        self.Canceled = false

        if not self.TweenIsQueued then
            self.Tweening = false
            return
        end

        self.TweenIsQueued = false
        self.Tweening = false
        local QueuedTween = self.QueuedTween

        self:Tween((unpack(QueuedTween)))
    end)
end

function u8:CancelTween() -- Line: 163
    self.Canceled = true
end

function v2.new() -- Line: 169; upvalues: u8 (val)
    local v1 = {}
    v1.MemoryLocation = tostring(v1):match("[0123456789ABCDEF]+")
    v1.TweenObjects = setmetatable(
        {},
        {__mode = "k"}
    )
    v1.Transparency = nil
    v1.InternalLastTweenPercentage = 0
    v1.Tweening = false
    v1.Canceled = false
    v1.TweenIsQueued = false
    v1.QueuedTween = {}

    return (setmetatable(v1, u8))
end

return v2