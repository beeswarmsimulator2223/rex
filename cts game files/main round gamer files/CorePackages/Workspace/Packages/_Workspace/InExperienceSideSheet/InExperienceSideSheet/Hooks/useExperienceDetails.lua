-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useExperienceDetails
-- Decompile time: 1.92 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local getUniverseId = require(InExperienceSideSheet.Utils.getUniverseId)

return function()
    -- Line: 16
    -- upvalues: getUniverseId (val), React (val), Signals (val), DataHydration (val), SignalsReact (val)
    local u1 = getUniverseId()
    local v1 = {u1}
    local v2 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 21; upvalues: Signals (upval), u1 (val), DataHydration (upval)
                return Signals.createComputed(function(a1) -- Line: 22; upvalues: u1 (upval), DataHydration (upval)
                    if not u1 then
                        return {isLoading = false}
                    end

                    local v1 = DataHydration.Game.getGameInfoStore(a1).getAndFetchGameInfo(u1)

                    return {
                        data = v1.data(a1),
                        isLoading = (v1.status(a1)) == DataHydration.DataStatus.NotReady,
                    }
                end)
            end,
            v1
        ))
    )
    local data = v2.data

    return if not data then nil else data.name, if not data then nil else data.creator, v2.isLoading
end