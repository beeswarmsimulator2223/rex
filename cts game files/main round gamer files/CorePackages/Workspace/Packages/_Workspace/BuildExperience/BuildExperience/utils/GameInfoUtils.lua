-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.GameInfoUtils
-- Decompile time: 2.41 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

return {
    useGameInfo = function(a1)
        -- Line: 14
        -- upvalues: React (val), Signals (val), DataHydration (val), SignalsReact (val)
        -- types: a1: number?
        local u4 = if a1 ~= nil then tostring(a1) else nil
        return SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 16; upvalues: Signals (upval), u4 (val), DataHydration (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 17
                        -- upvalues: u4 (upval), DataHydration (upval)
                        if u4 == nil then
                            return nil
                        end

                        return DataHydration.Game.getGameInfoStore(a1).getAndFetchGameInfo(u4).data(a1)
                    end)
                end,
                {u4}
            ))
        )
    end,
    isGameInfoReady = function(a1) -- Line: 29
        local v1 = false

        if a1 ~= nil then
            v1 = not a1.isUnavailable
        end

        return v1
    end,
    getGameInfoName = function(a1) -- Line: 34
        if a1 ~= nil
            and not a1.isUnavailable
            and typeof(a1.name) == "string"
            and a1.name ~= "" then
            return a1.name
        end

        return nil
    end,
    isTitleDescriptionReady = function(a1) -- Line: 44
        return (if a1 == nil or a1.isUnavailable then
            nil
        else
            if typeof(a1.name) ~= "string" then
                nil
            else
                if a1.name ~= "" then a1.name else nil)
            ~= nil
    end,
}