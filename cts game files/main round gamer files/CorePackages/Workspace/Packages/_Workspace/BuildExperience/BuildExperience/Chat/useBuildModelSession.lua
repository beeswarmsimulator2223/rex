-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useBuildModelSession
-- Decompile time: 2.83 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.CreatorAgentChat)

local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)
require(BuildExperience.Stores.GetBuildModelSelectionStore.createBuildModelSelectionStore)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: GetBuildModelSelectionStore (val), React (val), Signals (val), SignalsReact (val)
    -- types: a1: number?, a2: string?
    local u5 = GetBuildModelSelectionStore(false)
    local v1 = {u5, a1, a2}
    local u17 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 13; upvalues: Signals (upval), a1 (val), u5 (val), a2 (val)
                return Signals.createComputed(function(a1_2) -- Line: 14; upvalues: a1 (upval), u5 (upval), a2 (upval)
                    if a1 ~= nil and a1 > 0 then
                        return u5.getUniverse(a1, a1_2)
                    end

                    if a2 ~= nil then
                        return (u5.getDraft(a2, a1_2))
                    end

                    return nil
                end)
            end,
            v1
        ))
    )
    local v2 = {u17, a3}
    local u28 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 22; upvalues: Signals (upval), u17 (val), a3 (val)
                return Signals.createComputed(function(a1) -- Line: 23; upvalues: u17 (upval), a3 (upval)
                    if u17 ~= nil and u17.getSelection(a1) ~= nil and a3 ~= nil then
                        return (a3.getModels(a1))
                    end

                    return nil
                end)
            end,
            v2
        ))
    )
    local v3 = {u17}
    local u38 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 32; upvalues: Signals (upval), u17 (val)
                return Signals.createComputed(function(a1) -- Line: 33; upvalues: u17 (upval)
                    local v1 = if u17 == nil then nil else u17.getSelection(a1)
                    local isBusy = false

                    if v1 ~= nil then
                        isBusy = v1.isBusy
                    end

                    return isBusy
                end)
            end,
            v3
        ))
    )
    local v4 = {a3}
    local u48 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 39; upvalues: Signals (upval), a3 (val)
                return Signals.createComputed(function(a1) -- Line: 40; upvalues: a3 (upval)
                    local v1 = false

                    if a3 ~= nil then
                        v1 = a3.hasObservedModels(a1)
                    end

                    return v1
                end)
            end,
            v4
        ))
    )
    local v5 = {u17, u28}

    React.useEffect(
        function() -- Line: 45; upvalues: u17 (val), u28 (val)
            if u17 ~= nil and u28 ~= nil then
                u17.restoreTier(u28.current)
            end
        end,
        v5
    )

    return React.useMemo(
        function() -- Line: 50; upvalues: u17 (val), u28 (val), u38 (val), u48 (val)
            return {entry = u17, models = u28, isBusy = u38, hasObservedModels = u48}
        end,
        {u17, u28, u38, u48}
    )
end