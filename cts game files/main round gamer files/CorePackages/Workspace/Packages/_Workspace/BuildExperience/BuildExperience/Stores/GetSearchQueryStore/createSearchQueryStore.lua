-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore
-- Decompile time: 4.36 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u17 = game:DefineFastInt("MyStatsExperienceSearchDebounceMs", 200)

return function(a1) -- Line: 64; upvalues: u17 (val), Signals (val), SignalsReact (val); types: a1: table?
    local v1 = a1 or {}
    local debounceMs = v1.debounceMs

    if not debounceMs then
        debounceMs = u17
    end

    local schedule = v1.schedule

    if not schedule then
        schedule = task.delay
    end

    local cancel = v1.cancel

    if not cancel then
        cancel = task.cancel
    end

    local u15, u16 = Signals.createSignal("")
    local u20, u21 = Signals.createSignal("")
    local u25, u26 = Signals.createSignal(false)
    local u30 = Signals.createComputed(function(a1) -- Line: 76; upvalues: u25 (val), u15 (val)
        return u25(a1) and u15(a1) == ""
    end)
    local u31 = nil

    local function cancelPending() -- Line: 82; upvalues: u31 (ref), cancel (val)
        if u31 ~= nil then
            pcall(cancel, u31)

            u31 = nil
        end
    end

    return {
        getDraftQuery = u15,
        useDraftQuery = function() -- Line: 136; upvalues: SignalsReact (upval), u15 (val)
            return SignalsReact.useSignalState(u15)
        end,
        getDebouncedQuery = u20,
        useDebouncedQuery = function() -- Line: 140; upvalues: SignalsReact (upval), u20 (val)
            return SignalsReact.useSignalState(u20)
        end,
        getIsSearchActive = u25,
        useIsSearchActive = function() -- Line: 144; upvalues: SignalsReact (upval), u25 (val)
            return SignalsReact.useSignalState(u25)
        end,
        getShowEmptyState = u30,
        useShowEmptyState = function() -- Line: 148; upvalues: SignalsReact (upval), u30 (val)
            return SignalsReact.useSignalState(u30)
        end,
        setQuery = function(a1)
            -- Line: 92
            -- upvalues: u16 (val), u31 (ref), cancel (val), u20 (val), debounceMs (val), schedule (val), u21 (val)
            -- types: a1: string
            u16(a1)

            if u31 ~= nil then
                pcall(cancel, u31)

                u31 = nil
            end

            if a1 == u20() then
                return
            end

            u31 = schedule(
                debounceMs / 1000,
                function() -- Line: 102; upvalues: u31 (upval), u21 (upval), a1 (val)
                    u31 = nil
                    u21(a1)
                end
            )
        end,
        setIsSearchActive = u26,
        beginSearch = function() -- Line: 114; upvalues: u26 (val)
            u26(true)
        end,
        endSearch = function() -- Line: 118; upvalues: u31 (ref), cancel (val), u16 (val), u21 (val), u26 (val)
            if u31 ~= nil then
                pcall(cancel, u31)

                u31 = nil
            end

            u16("")
            u21("")
            u26(false)
        end,
        endSearchIfEmpty = function() -- Line: 126; upvalues: u15 (val), u26 (val)
            if u15() == "" then
                u26(false)
            end
        end,
        clear = function() -- Line: 108; upvalues: u31 (ref), cancel (val), u16 (val), u21 (val)
            if u31 ~= nil then
                pcall(cancel, u31)

                u31 = nil
            end

            u16("")
            u21("")
        end,
        destroy = function() -- Line: 132; upvalues: u31 (ref), cancel (val)
            if u31 ~= nil then
                pcall(cancel, u31)

                u31 = nil
            end
        end,
    }
end