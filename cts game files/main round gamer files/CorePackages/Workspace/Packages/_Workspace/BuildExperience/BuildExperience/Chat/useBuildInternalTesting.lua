-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useBuildInternalTesting
-- Decompile time: 9.93 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(BuildExperience.Stores.GetBuildModelSelectionStore.createBuildModelSelectionStore)
require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local experimentOverride = CreatorAgentChat.experimentOverride
local u33 = setmetatable(
    {},
    {__mode = "k"}
)

return function(a1, a2, a3)
    -- Line: 15
    -- upvalues: React (val), u33 (val), experimentOverride (val), Signals (val), SignalsReact (val)
    -- types: a3: string?
    local u6 = React.useRef(nil)
    local v1 = {a1, a2, a3}
    local u14 = React.useMemo(
        function()
            -- Line: 26
            -- upvalues: a2 (val), a1 (val), u6 (val), u33 (upval), a3 (val), experimentOverride (upval)
            local v1 = a2 or a1
            local current = u6.current
            local pending = if v1 == nil then nil else u33[v1]

            if pending == nil
                and current ~= nil
                and current.entry == a1
                and current.routeSessionId == a3 then
                if current.session == nil or current.session.getCasSessionId() == nil then
                    pending = current.pending
                end
            end

            if pending ~= nil then
                if v1 ~= nil then
                    u33[v1] = pending
                end

                u6.current = {entry = a1, session = a2, routeSessionId = a3, pending = pending}

                return pending
            end

            local u33_2 = experimentOverride.createPendingKey()
            local u34 = 0
            local v2 = {
                key = u33_2,
                retain = function() -- Line: 51; upvalues: u34 (ref), experimentOverride (upval), u33_2 (val)
                    u34 = u34 + 1
                    return function() -- Line: 53; upvalues: u34 (upval), experimentOverride (upval), u33_2 (upval)
                        u34 = u34 - 1

                        if u34 == 0 then
                            experimentOverride.clear(u33_2)
                        end
                    end
                end,
            }

            if v1 ~= nil then
                u33[v1] = v2
            end

            u6.current = {entry = a1, session = a2, routeSessionId = a3, pending = v2}

            return v2
        end,
        v1
    )
    local u18 = React.useRef(nil)
    local v2 = {a1, a2}
    local u25 = React.useMemo(
        function() -- Line: 68
            return {}
        end,
        v2
    )
    local v3 = {u25}

    React.useLayoutEffect(
        function() -- Line: 71; upvalues: u18 (val), u25 (val)
            u18.current = u25
            return function() -- Line: 73; upvalues: u18 (upval)
                u18.current = nil
            end
        end,
        v3
    )

    v3 = {u14}
    React.useEffect(
        function() -- Line: 77; upvalues: u14 (val)
            return u14.retain()
        end,
        v3
    )

    v3 = {a2, u14}
    local u44 = React.useCallback(
        function() -- Line: 81; upvalues: experimentOverride (upval), a2 (val), u14 (val)
            local getKey = experimentOverride.getKey
            return getKey(if a2 == nil then nil else a2.getCasSessionId()) or u14.key
        end,
        v3
    )
    local v4 = {a2, u44}
    v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 84; upvalues: Signals (upval), a2 (val), experimentOverride (upval), u44 (val)
                return Signals.createComputed(
                    function(a1) -- Line: 85; upvalues: a2 (upval), experimentOverride (upval), u44 (upval)
                        if a2 ~= nil then
                            a2.getModels(a1)
                        end

                        return experimentOverride.getInternalSelection(u44(), a1)
                    end,
                    function(a1, a2) -- Line: 91
                        local v1 = false

                        if a1.isSelected == a2.isSelected then
                            v1 = false

                            if a1.previewHash == a2.previewHash then
                                v1 = a1.previewSpecName == a2.previewSpecName
                            end
                        end

                        return v1
                    end
                )
            end,
            v4
        ))
    )

    local function canEdit() -- Line: 98; upvalues: a1 (val), u18 (val), u25 (val)
        local v1 = if a1 == nil then nil else a1.getSelection(false)
        local v2 = false

        if u18.current == u25 then
            v2 = false

            if v1 ~= nil then
                v2 = not v1.isBusy
            end
        end

        return v2
    end

    local function adoptPending() -- Line: 102; upvalues: a2 (val), u14 (val)
        if a2 ~= nil then
            a2.setPendingExperimentKey(u14.key)
        end
    end

    local v5 = {a2, u14}

    React.useLayoutEffect(
        function() -- Line: 107; upvalues: a2 (val), experimentOverride (upval), u14 (val)
            if a2 ~= nil and experimentOverride.has(u14.key) then
                a2.setPendingExperimentKey(u14.key)
            end
        end,
        v5
    )

    local v6 = nil

    if a1 ~= nil then
        v6 = {
            isSelected = v3.isSelected,
            previewHash = v3.previewHash,
            previewSpecName = v3.previewSpecName,
            onSelect = function()
                -- Line: 119
                -- upvalues: a1 (val), u18 (val), u25 (val), experimentOverride (upval), u44 (val), a2 (val), u14 (val)
                local v1 = if a1 == nil then nil else a1.getSelection(false)
                local v2 = false

                if u18.current == u25 then
                    v2 = false

                    if v1 ~= nil then
                        v2 = not v1.isBusy
                    end
                end

                if v2 then
                    experimentOverride.selectInternal(u44(), true)

                    if a2 ~= nil then
                        a2.setPendingExperimentKey(u14.key)
                    end
                end
            end,
            onSaveSpec = function(a1_2, a2_2)
                -- Line: 125
                -- upvalues: a1 (val), u18 (val), u25 (val), experimentOverride (upval), u44 (val), a2 (val), u14 (val)
                -- types: a1_2: string?
                local v1 = if a1 == nil then nil else a1.getSelection(false)
                local v2 = false

                if u18.current == u25 then
                    v2 = false

                    if v1 ~= nil then
                        v2 = not v1.isBusy
                    end
                end

                if v2 and experimentOverride.getInternalSelection(u44(), false).isSelected then
                    experimentOverride.set(u44(), a1_2, a2_2)
                    experimentOverride.selectInternal(u44(), true)

                    if a2 ~= nil then
                        a2.setPendingExperimentKey(u14.key)
                    end
                end
            end,
            onExit = function()
                -- Line: 132
                -- upvalues: a1 (val), u18 (val), u25 (val), experimentOverride (upval), u44 (val), a2 (val), u14 (val)
                local v1 = if a1 == nil then nil else a1.getSelection(false)
                local v2 = false

                if u18.current == u25 then
                    v2 = false

                    if v1 ~= nil then
                        v2 = not v1.isBusy
                    end
                end

                if v2 and experimentOverride.getInternalSelection(u44(), false).isSelected then
                    experimentOverride.selectInternal(u44(), false)

                    if a2 ~= nil then
                        a2.setPendingExperimentKey(u14.key)
                    end
                end
            end,
        }
    end

    return v6, u14.key
end