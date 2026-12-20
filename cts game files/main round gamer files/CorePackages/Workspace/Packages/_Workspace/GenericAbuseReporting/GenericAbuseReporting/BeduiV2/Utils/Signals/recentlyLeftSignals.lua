-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Signals.recentlyLeftSignals
-- Decompile time: 4.91 ms

local Players = game:GetService("Players")
local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local Signals = require(Parent.Signals)

local function createRecentlyLeftStore(a1) -- Line: 43; upvalues: Signals (val), Players (val); types: a1: function?
    local clock = a1

    if not clock then
        clock = os.clock
    end

    local u6, u7 = Signals.createSignal({})
    local u11 = Signals.createComputed(function(a1) -- Line: 46; upvalues: u6 (val)
        local v1 = {}

        for i in u6(a1) do
            v1[i] = true
        end

        return v1
    end)
    local u12 = false

    local function prune(a1) -- Line: 55; upvalues: clock (val); types: a1: table
        local v1 = clock()
        local v2 = {}

        for i, j in a1 do
            if v1 - j.leftAtClock <= 120 then
                v2[i] = j
            end
        end

        return v2
    end

    local function handlePlayerRemoving(a1)
        -- Line: 67
        -- upvalues: Players (upval), u6 (val), clock (val), u7 (val), prune (val)
        -- types: a1: userdata
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer and a1.UserId == LocalPlayer.UserId then
            return
        end

        local v1 = table.clone(u6(false))
        local v2 = tostring(a1.UserId)
        v1[v2] = {
            userId = a1.UserId,
            username = a1.Name,
            displayName = a1.DisplayName,
            leftAtClock = clock(),
        }

        u7((prune(v1)))
    end

    local function handlePlayerAdded(a1) -- Line: 83; upvalues: u6 (val), u7 (val), prune (val); types: a1: userdata
        local v1 = u6(false)

        if v1[tostring(a1.UserId)] == nil then
            return
        end

        local v2 = table.clone(v1)
        v2[(tostring(a1.UserId))] = nil

        u7((prune(v2)))
    end

    return {
        init = function()
            -- Line: 93
            -- upvalues: u12 (ref), Players (upval), handlePlayerRemoving (val), handlePlayerAdded (val)
            if u12 then
                return
            end

            u12 = true
            Players.PlayerRemoving:Connect(handlePlayerRemoving)
            Players.PlayerAdded:Connect(handlePlayerAdded)
        end,
        getRecentlyLeft = function() -- Line: 102; upvalues: prune (val), u6 (val)
            local v1 = {}

            for i, j in (prune(u6(false))) do
                table.insert(
                    v1,
                    {
                        userId = j.userId,
                        username = j.username,
                        displayName = j.displayName,
                    }
                )
            end

            return v1
        end,
        getRecentlyLeftIds = function() -- Line: 115; upvalues: u11 (val)
            return u11
        end,
        handlePlayerRemoving = handlePlayerRemoving,
        handlePlayerAdded = handlePlayerAdded,
    }
end

local v1 = createRecentlyLeftStore()

return {
    init = v1.init,
    getRecentlyLeft = v1.getRecentlyLeft,
    getRecentlyLeftIds = v1.getRecentlyLeftIds,
    handlePlayerRemoving = v1.handlePlayerRemoving,
    handlePlayerAdded = v1.handlePlayerAdded,
    createRecentlyLeftStore = createRecentlyLeftStore,
}