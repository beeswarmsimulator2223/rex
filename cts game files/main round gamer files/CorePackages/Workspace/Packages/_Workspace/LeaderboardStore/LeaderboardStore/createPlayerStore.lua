-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LeaderboardStore.LeaderboardStore.createPlayerStore
-- Decompile time: 16.88 ms

local Parent = script.Parent.Parent
local Signals = require(Parent.Signals)
local createSignalMap = require(Parent.CoreScriptsRoactCommon).Utilities.createSignalMap
local createRBXEventSignal = require(script.Parent.createRBXEventSignal)
local isValidStat = require(script.Parent.isValidStat)
local getScoreValue = require(script.Parent.getScoreValue)

require(script.Parent.LeaderboardStoreTypes)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 51
    -- upvalues: Signals (val), createSignalMap (val), createRBXEventSignal (val), getScoreValue (val)
    -- upvalues: isValidStat (val)
    -- types: a1: userdata, a2: function, a3: function, a4: function, a5: function, a6: function
    local u6 = {}
    local u7 = {}
    local v1, u12 = Signals.createSignal(0)
    local u14 = createSignalMap()
    local u15 = "Neutral"
    local u16 = {order = v1, stats = u14}

    local function getPlayerTeam() -- Line: 72; upvalues: a1 (val)
        return a1.Team or "Neutral"
    end

    local function addStatConnection(a1, a2, a3) -- Line: 77; upvalues: u7 (ref); types: a1: string, a2: string
        if u7[a1] == nil then
            u7[a1] = {}
        end

        u7[a1][a2] = a3
    end

    local function _removeStatConnection(a1, a2) -- Line: 84; upvalues: u7 (ref); types: a1: string, a2: string
        local v1 = u7[a1]

        if v1 == nil then
            return
        end

        local v2 = v1[a2]

        if v2 then
            if v2.Disconnect then
                v2:Disconnect()
            end

            v1[a2] = nil
        end
    end

    local function onStatAdded(a1)
        -- Line: 99
        -- upvalues: createRBXEventSignal (upval), Signals (upval), getScoreValue (upval), a2 (val), u14 (val), a4 (val)
        -- upvalues: u15 (ref), a5 (val), u7 (ref)
        local Value = a1.Value
        local u5, u6 = createRBXEventSignal(a1.Changed, Value)
        local u10 = Signals.createComputed(function(a1) -- Line: 102; upvalues: getScoreValue (upval), u5 (val)
            return getScoreValue(u5(a1))
        end)

        a2(a1)
        u14.setData(a1.Name, u10, false)

        local u23 = Signals.createEffect(function(a1_2)
            -- Line: 111
            -- upvalues: u10 (val), a4 (upval), u15 (upval), a1 (val), a5 (upval)
            u10(a1_2)
            a4(u15, a1.Name)
            a5(u15, a1.Name)
        end)
        local Name = a1.Name
        local v1 = {
            Disconnect = function() -- Line: 118; upvalues: u23 (val), u6 (val)
                u23()
                u6:Disconnect()
            end,
        }

        if u7[Name] == nil then
            u7[Name] = {}
        end

        u7[Name].StatChanged = v1
        local v2 = a1.ChildAdded:Connect(function() -- Line: 125; upvalues: a2 (upval), a1 (val)
            a2(a1)
        end)
        local Name_2 = a1.Name

        if u7[Name_2] == nil then
            u7[Name_2] = {}
        end

        u7[Name_2].StatChildAdded = v2
        v1 = a1.ChildRemoved:Connect(function() -- Line: 130; upvalues: a2 (upval), a1 (val)
            a2(a1)
        end)
        local Name_3 = a1.Name

        if u7[Name_3] == nil then
            u7[Name_3] = {}
        end

        u7[Name_3].StatChildRemoved = v1
    end

    local function onStatRemoved(a1) -- Line: 136; upvalues: u7 (ref), u14 (val), a3 (val)
        local v1 = u7[a1.Name]

        if v1 == nil then
            return
        end

        for k, v in pairs(v1) do
            if v.Disconnect then
                v:Disconnect()
            end
        end

        u7[a1.Name] = nil
        u14.removeData(a1.Name, false)
        a3(a1)
    end

    local function leaderstatsAdded(a1)
        -- Line: 152
        -- upvalues: isValidStat (upval), onStatAdded (val), u6 (ref), onStatRemoved (val)
        local v1 = a1.ChildAdded:Connect(function(a1) -- Line: 153; upvalues: isValidStat (upval), onStatAdded (upval)
            if isValidStat(a1) then
                onStatAdded(a1)
            end
        end)
        u6.leaderstatsChildAdded = v1
        local v2 = a1.ChildRemoved:Connect(function(a1)
            -- Line: 160
            -- upvalues: isValidStat (upval), onStatRemoved (upval)
            if isValidStat(a1) then
                onStatRemoved(a1)
            end
        end)
        u6.leaderstatsChildRemoved = v2

        for i, v in ipairs((a1:GetChildren())) do
            if isValidStat(v) then
                onStatAdded(v)
            end
        end
    end

    local function onPlayerChildAdded(a1) -- Line: 176; upvalues: leaderstatsAdded (val), u6 (ref)
        local v1 = a1.Name == "leaderstats"
        local v2 = a1:IsA("ValueBase") or a1:IsA("Folder") or a1:IsA("Model")

        if not v1 and not v2 then
            return
        end

        local v3 = a1.Changed:Connect(function(a1_2) -- Line: 183; upvalues: a1 (val), leaderstatsAdded (upval)
            if a1_2 == "Name" and a1.Name == "leaderstats" then
                leaderstatsAdded(a1)
            end
        end)
        u6.LeaderstatNameChanged = v3

        if a1.Name == "leaderstats" then
            leaderstatsAdded(a1)
        end
    end

    local function onPlayerChildRemoved(a1)
        -- Line: 197
        -- upvalues: isValidStat (upval), onStatRemoved (val), a6 (val), a5 (val), u15 (ref)
        if a1.Name == "leaderstats" then
            for i, v in ipairs((a1:GetChildren())) do
                if isValidStat(v) then
                    onStatRemoved(v)
                end
            end

            a6()
        end

        a5(u15)
    end

    local function connectPlayerEvents()
        -- Line: 212
        -- upvalues: a1 (val), onPlayerChildAdded (val), u6 (ref), onPlayerChildRemoved (val), leaderstatsAdded (val)
        local v1 = a1.ChildAdded:Connect(function(a1) -- Line: 213; upvalues: onPlayerChildAdded (upval)
            onPlayerChildAdded(a1)
        end)
        u6.PlayerChildAdded = v1
        local v2 = a1.ChildRemoved:Connect(function(a1) -- Line: 218; upvalues: onPlayerChildRemoved (upval)
            onPlayerChildRemoved(a1)
        end)
        u6.PlayerChildRemoved = v2
        local leaderstats = a1:FindFirstChild("leaderstats")

        if leaderstats then
            leaderstatsAdded(leaderstats)
            return
        end

        for i, v in ipairs(a1:GetChildren()) do
            onPlayerChildAdded(v)
        end
    end

    u15 = a1.Team or "Neutral"

    connectPlayerEvents()

    return {
        getPlayer = function() -- Line: 276; upvalues: a1 (val)
            return a1
        end,
        getPlayerEntry = function() -- Line: 279; upvalues: u16 (val)
            return u16
        end,
        getStatValue = function(a1, a2) -- Line: 238; upvalues: u14 (val); types: a1: string
            local v1 = u14.getData(a1, false)

            if v1 then
                return v1(a2)
            end

            return nil
        end,
        getTeam = function() -- Line: 283; upvalues: u15 (ref)
            return u15
        end,
        setOrder = function(a1) -- Line: 246; upvalues: u12 (val); types: a1: number
            u12(a1)
        end,
        setTeam = function(a1) -- Line: 250; upvalues: u15 (ref)
            u15 = a1
        end,
        destroy = function() -- Line: 254; upvalues: u7 (ref), u6 (ref)
            for k, v in pairs(u7) do
                for k2, i in pairs(v) do
                    if i.Disconnect then
                        i:Disconnect()
                    end
                end
            end

            u7 = {}

            for k3, j in pairs(u6) do
                if j.Disconnect then
                    j:Disconnect()
                end
            end

            u6 = {}
        end,
    }
end