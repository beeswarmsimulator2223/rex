-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.useJoinUserActions
-- Decompile time: 1.72 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local ProfileCTAStore = DataHydration.Profile.ProfileCTAStore
local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local u29 = createComputed(function() -- Line: 40
    return nil
end)
local u32 = createComputed(function() -- Line: 43; upvalues: DataStatus (val)
    return DataStatus.NotReady
end)

return function(a1, a2, a3)
    -- Line: 47
    -- upvalues: React (val), FFlagJoinabilityCTARefactor (val), ProfileCTAStore (val), useSignalState (val), u29 (val)
    -- upvalues: u32 (val)
    -- types: a1: string, a2: boolean?
    local u4 = a2 == true
    local v1 = React.useRef(nil)
    local v2 = {a1, u4, a3}
    local v3 = React.useMemo(
        function()
            -- Line: 55
            -- upvalues: FFlagJoinabilityCTARefactor (upval), a1 (val), u4 (val), ProfileCTAStore (upval)
            if FFlagJoinabilityCTARefactor and a1 ~= "" and u4 then
                local getJoinUserActions = ProfileCTAStore.get().getJoinUserActions

                if getJoinUserActions then
                    return getJoinUserActions(a1, true)
                end
            end

            return nil
        end,
        v2
    )

    if v3 then
        v1.current = {userId = a1, result = v3}
    end

    local current = v1.current
    local result = v3

    if result == nil and current and current.userId == a1 then
        result = current.result
    end

    return (useSignalState(if not result then u29 else result.data)),
        (useSignalState(if not result then u32 else result.status))
end