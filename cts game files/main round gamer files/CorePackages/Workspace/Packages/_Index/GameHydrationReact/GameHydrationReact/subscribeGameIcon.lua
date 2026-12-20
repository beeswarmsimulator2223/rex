-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameHydrationReact.GameHydrationReact.subscribeGameIcon
-- Decompile time: 1.36 ms

local Parent = script:FindFirstAncestor("GameHydrationReact").Parent
local Signals = require(Parent.Signals)
local DataHydration = require(Parent.DataHydration)

local function toId(a1) -- Line: 27
    if a1 ~= nil then
        return (tostring(a1))
    end

    return nil
end

return function(a1) -- Line: 39; upvalues: DataHydration (val), Signals (val); types: a1: table
    local u5 = DataHydration.Game.getGameIconStore(false)
    local universeId = a1.universeId
    local u16, u17 = Signals.createSignal(if universeId == nil then nil else tostring(universeId))
    local u18 = nil
    local u19 = true
    local v1 = Signals.createEffect(function(a1_2)
        -- Line: 47
        -- upvalues: u16 (val), u18 (ref), u5 (val), a1 (val), u19 (ref)
        local v1 = u16(a1_2)
        u18 = if v1 ~= nil then u5.getGameIcon(v1, a1.size).data(a1_2) else nil

        if u19 then
            u19 = false
            return
        end

        a1.onChange(u18)
    end)

    return {
        getCurrent = function() -- Line: 66; upvalues: u18 (ref)
            return u18
        end,
        update = function(a1) -- Line: 69; upvalues: u17 (val)
            u17(if a1 == nil then nil else tostring(a1))
        end,
        dispose = v1,
    }
end