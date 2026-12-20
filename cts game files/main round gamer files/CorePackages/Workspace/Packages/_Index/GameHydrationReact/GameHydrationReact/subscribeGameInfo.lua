-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.subscribeGameInfo
-- Decompile time: 1.25 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local Signals = require(Parent.Signals)
local DataHydration = require(Parent.DataHydration)

local function toId(a1) -- Line: 32
    if a1 ~= nil then
        return (tostring(a1))
    end

    return nil
end

return function(a1) -- Line: 47; upvalues: DataHydration (val), Signals (val); types: a1: table
    local u5 = DataHydration.Game.getGameInfoStore(false)
    local u10 = DataHydration.Game.getVotesStore(false)
    local createSignal = Signals.createSignal
    local universeId = a1.universeId
    local u21, u22 = createSignal(if universeId == nil then nil else tostring(universeId))
    local u23 = {}
    local v1 = Signals.createEffect(function(a1_2)
        -- Line: 55
        -- upvalues: u21 (val), u23 (ref), u5 (val), u10 (val), a1 (val)
        local v1 = u21(a1_2)
        u23 = if v1 ~= nil then
            {
                gameInfo = u5.getGameInfo(v1).data(a1_2),
                votes = u10.getVote(v1).data(a1_2),
            }
        else
            {}

        a1.onChange(u23)
    end)

    return {
        getCurrent = function() -- Line: 70; upvalues: u23 (ref)
            return u23
        end,
        update = function(a1) -- Line: 73; upvalues: u22 (val)
            u22(if a1 == nil then nil else tostring(a1))
        end,
        dispose = v1,
    }
end