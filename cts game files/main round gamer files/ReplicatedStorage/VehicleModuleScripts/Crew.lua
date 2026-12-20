-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Crew
-- Decompile time: 66.68 ms

local u0 = {}
u0.__index = u0
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CrewRole = require((ReplicatedStorage:WaitForChild("VehicleModuleScripts")):WaitForChild("CrewRole"))

function u0.getRole(a1) -- Line: 9
    return a1:match("^%a+") or a1
end

function u0.getNum(a1) -- Line: 13
    return tonumber((a1:match("%d+$"))) or 0
end

function u0.init(a1) -- Line: 17; upvalues: u0 (val), ReplicatedStorage (val)
    local Name, _shared, _shared_2, v1
    local u128 = setmetatable(
        {},
        u0
    )
    u128.module = a1
    u128.chassis = a1.chassis
    u128.player = a1.player
    local crewAttr = a1.crewAttr or {}
    u128.crewAttr = crewAttr

    table.sort(
        u128.crewAttr,
        function(a1, a2) -- Line: 25
            return (a1.Name:lower()) < a2.Name:lower()
        end
    )

    u128.crewTbl = require(ReplicatedStorage:WaitForChild("crewtbl"))
    u128._rRepCrew = ReplicatedStorage:WaitForChild("ReplaceCrew", 5)
    u128._rReplenish = ReplicatedStorage:WaitForChild("ReplenishCrew", 5)
    u128.replenishing = false
    u128.byName = {}
    u128.replacedState = {}
    u128.replacingInProgress = {}
    u128.wasReplaced = {}
    u128.handoffPending = {}
    u128.replenishPending = {}
    u128.filledBy = {}
    u128.sharedKeyMap = {}
    u128.iconMap = {}
    u128.reservedAsReplacer = {}

    for i, v in ipairs(u128.crewAttr) do
        Name = v.Name
        u128.byName[Name] = v
        u128.replacedState[Name] = false
        u128.replacingInProgress[Name] = false
        u128.wasReplaced[Name] = false
        u128.handoffPending[Name] = false
        u128.replenishPending[Name] = false
        u128.reservedAsReplacer[Name] = false
        v1 = u0.getRole(Name)
        u128.sharedKeyMap[Name] = "Replacing" .. Name
        _shared = shared
        _shared[u128.sharedKeyMap[Name]] = false
        _shared_2 = shared
        _shared_2["cancelRepair" .. Name] = false
        u128.iconMap[Name] = if v1 ~= "Driver" then
            if v1 ~= "Gunner" then
                if v1 ~= "Loader" then
                    if v1 ~= "Commander" then "rbxassetid://80995494634573" else "rbxassetid://120453224890453"
                else
                    "rbxassetid://13295549673"
            else
                "rbxassetid://6725925001"
        else
            "rbxassetid://6725924912"
    end

    shared.totalCrew = #u128.crewAttr
    shared.counterCrew = #u128.crewAttr
    a1.currentCrew = #u128.crewAttr
    u128.viableArmed = false

    task.delay(
        3,
        function() -- Line: 73; upvalues: u128 (val)
            u128.viableArmed = true
        end
    )

    u128._pendingTimers = {}
    u128.chassis.Destroying:Once(function() -- Line: 78; upvalues: u128 (val)
        for k in pairs(u128._pendingTimers) do
            pcall(task.cancel, k)
        end

        table.clear(u128._pendingTimers)
    end)

    u128.funcs = require(script:WaitForChild("funcs"))

    return u128
end

function u0.isAlive(a1, a2) -- Line: 89
    local v1 = false

    if a2 ~= nil then
        v1 = false

        if a2.Parent ~= nil then
            v1 = false

            if a2:GetAttribute("Health") ~= nil then
                v1 = 0 < (a2:GetAttribute("Health"))
            end
        end
    end

    return v1
end

function u0:aliveCount() -- Line: 96
    local v1 = 0
    local v2 = self

    for i, v in ipairs(self.crewAttr) do
        if v2:isAlive(v) or v2.handoffPending[v.Name] then
            v1 = v1 + 1
        end
    end

    return v1
end

function u0:roleMembers(a2) -- Line: 106; upvalues: u0 (val)
    local v1 = {}

    for i, v in ipairs(self.crewAttr) do
        if u0.getRole(v.Name) == a2 then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 113; upvalues: u0 (upval)
            return (u0.getNum(a1.Name)) < u0.getNum(a2.Name)
        end
    )

    return v1
end

function u0:aliveRoleCount(a2) -- Line: 119
    local v1 = 0

    for i, v in ipairs(self:roleMembers(a2)) do
        if self:isAlive(v) then
            v1 = v1 + 1
        end
    end

    return v1
end

function u0:findReplacement(a2) -- Line: 129; upvalues: u0 (val)
    local Name
    local v1 = u0.getRole(a2)
    local v2 = u0.getNum(a2)
    local v3 = self:roleMembers(v1)

    for i, v in ipairs(v3) do
        if self:isAlive(v) and u0.getNum(v.Name) < v2 then
            return nil
        end
    end

    for i2, i3 in ipairs(v3) do
        Name = i3.Name

        if v2 < u0.getNum(Name)
            and self:isAlive(i3)
            and not self.wasReplaced[Name]
            and not self.replacingInProgress[Name]
            and not self.reservedAsReplacer[Name] then
            return Name
        end
    end

    if v3[1] and u0.getNum(v3[1].Name) < v2 then
        return nil
    end

    local function isCritical(a1) -- Line: 155
        local v1 = true

        if a1 ~= "Driver" then
            v1 = a1 == "Gunner"
        end

        return v1
    end

    local function takeFrom(a1, a2) -- Line: 159; upvalues: self (val), u0 (upval)
        local Name, v1
        local v2 = self:roleMembers(a1)
        local v3 = nil

        if a2 then
            for i, v in ipairs(v2) do
                if self:isAlive(v) then
                    v3 = u0.getNum(v.Name)
                    break
                end
            end

            if not v3 then
                return nil
            end
        end

        for i2 = #v2, 1, -1 do
            v1 = v2[i2]
            Name = v1.Name

            if self:isAlive(v1)
                and not self.wasReplaced[Name]
                and not self.replacingInProgress[Name]
                and not self.reservedAsReplacer[Name] then
                if a2 and not (v3 < u0.getNum(Name)) then
                    continue
                end

                return Name
            end
        end

        return nil
    end

    local v4 = true

    if v1 ~= "Driver" then
        v4 = v1 == "Gunner"
    end

    if v4 then
        return takeFrom(if v1 ~= "Driver" then "Driver" else "Gunner", true)
            or takeFrom("Loader", true) or takeFrom("Commander", false) or takeFrom("Loader", false)
    end

    if v1 == "Loader" then
        return takeFrom("Driver", true) or takeFrom("Gunner", true) or takeFrom("Commander", false)
    end

    return nil
end

function u0:tryReplace(a2, a3, a4) -- Line: 197; upvalues: CrewRole (val)
    if self.chassis:GetAttribute("Dead") or not CrewRole.replacer() then
        return
    end

    local u13 = self.byName[a2]

    if not u13
        or self:isAlive(u13)
        or self.wasReplaced[a2]
        or self.replacingInProgress[a2]
        or self.handoffPending[a2]
        or shared[a3] then
        return
    end

    if (self:aliveCount()) < 2 then
        return
    end

    local PlayerGui = self.player:FindFirstChild("PlayerGui")
    local RepairGUIs = PlayerGui and PlayerGui:FindFirstChild("RepairGUIs")
    local v1 = RepairGUIs and RepairGUIs:FindFirstChild("Frame")

    if not v1 or v1:FindFirstChild(a2) then
        return
    end

    self.filledBy[a2] = nil
    local u61 = self:findReplacement(a2)

    if not u61 then
        self.replacedState[a2] = true
        return
    end

    self.reservedAsReplacer[u61] = true
    self.replacingInProgress[a2] = true
    self.replacedState[a2] = false
    shared[a3] = true
    local _shared = shared
    _shared["cancelRepair" .. a2] = false

    self.funcs.startRepairSpinner(self, a2, a4)

    local u87 = nil
    u87 = task.delay(
        10,
        function() -- Line: 236; upvalues: self (val), u87 (ref), a2 (val), u61 (val), a3 (val), u13 (val), a4 (val)
            self._pendingTimers[u87] = nil

            local function release() -- Line: 238; upvalues: self (upval), a2 (upval), u61 (upval), a3 (upval)
                self.replacingInProgress[a2] = false
                self.reservedAsReplacer[u61] = nil
                shared[a3] = false
            end

            if shared["cancelRepair" .. a2] then
                self.replacedState[a2] = false
                self.replacingInProgress[a2] = false
                self.reservedAsReplacer[u61] = nil
                shared[a3] = false

                return
            end

            if self.chassis:GetAttribute("Dead") then
                self.replacingInProgress[a2] = false
                self.reservedAsReplacer[u61] = nil
                shared[a3] = false

                return
            end

            if self:isAlive(u13) then
                self.replacedState[a2] = false
                self.replacingInProgress[a2] = false
                self.reservedAsReplacer[u61] = nil
                shared[a3] = false

                return
            end

            local v1 = self.byName[u61]

            if v1 and self:isAlive(v1) then
                self.replacedState[a2] = true
                self.wasReplaced[u61] = true
                self.filledBy[a2] = u61
                self.handoffPending[a2] = true

                self._rRepCrew:FireServer(u13, v1)

                local u94 = nil
                u94 = task.delay(
                    3,
                    function() -- Line: 279; upvalues: self (upval), u94 (ref), a2 (upval)
                        self._pendingTimers[u94] = nil
                        self.handoffPending[a2] = false

                        self:checkViable()
                    end
                )
                self._pendingTimers[u94] = true
                self.replacingInProgress[a2] = false
                self.reservedAsReplacer[u61] = nil
                shared[a3] = false

                return
            end

            self.replacingInProgress[a2] = false
            self.reservedAsReplacer[u61] = nil
            shared[a3] = false

            if not self.chassis:GetAttribute("Dead")
                and not self:isAlive(u13)
                and 2 <= (self:aliveCount()) then
                self:tryReplace(a2, a3, a4)
                return
            end

            self.replacedState[a2] = true
        end
    )
    self._pendingTimers[u87] = true
end

function u0:criticalRoleUnrecoverable() -- Line: 291
    local Name, v1, v2
    local _ipairs = ipairs
    local v3 = self

    for i, v in _ipairs({"Driver", "Gunner"}) do
        v1 = v3:roleMembers(v)

        if #v1 > 0 and v3:aliveRoleCount(v) == 0 then
            v2 = false

            for i2, i3 in ipairs(v1) do
                Name = i3.Name

                if not v3.handoffPending[Name]
                    and not v3.replacingInProgress[Name]
                    and not v3:findReplacement(Name) then
                    continue
                end

                v2 = true
                break
            end

            if not v2 then
                return true
            end
        end
    end

    return false
end

function u0:checkViable() -- Line: 313
    if not self.viableArmed or self.chassis:GetAttribute("Dead") or #self.crewAttr < 2 then
        return
    end

    if (self:aliveCount()) < 2 then
        self.funcs.knockOut(self)
        return
    end

    if self:criticalRoleUnrecoverable() then
        self.funcs.knockOut(self)
    end
end

function u0.bindEvents(a1) -- Line: 326
    a1.funcs.bindEvents(a1)
end

return u0