-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useBuildModelSelection
-- Decompile time: 3.70 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetBuildModelSelectionStore = require(BuildExperience.Stores.GetBuildModelSelectionStore)

require(BuildExperience.Stores.GetBuildModelSelectionStore.createBuildModelSelectionStore)
require(Parent.DataHydration.CreatorAgentChat)
require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 12
    -- upvalues: GetBuildModelSelectionStore (val), React (val), Signals (val), SignalsReact (val)
    -- types: a1: number?, a2: string?, a5: boolean?
    local u8 = GetBuildModelSelectionStore(false)
    local v1 = {u8, a1, a2, a3}
    local u21 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 21; upvalues: Signals (upval), a3 (val), a1 (val), u8 (val), a2 (val)
                return Signals.createComputed(function(a1_2)
                    -- Line: 22
                    -- upvalues: a3 (upval), a1 (upval), u8 (upval), a2 (upval)
                    if a3 ~= nil then
                        return nil
                    end

                    if a1 ~= nil and a1 > 0 then
                        return u8.getUniverse(a1, a1_2)
                    end

                    if a2 ~= nil then
                        return (u8.getDraft(a2, a1_2))
                    end

                    return nil
                end)
            end,
            v1
        ))
    )
    local v2 = {u21}
    local u31 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 33; upvalues: Signals (upval), u21 (val)
                return Signals.createComputed(function(a1) -- Line: 34; upvalues: u21 (upval)
                    if u21 ~= nil then
                        return (u21.getSelection(a1))
                    end

                    return nil
                end)
            end,
            v2
        ))
    )
    local v3 = {u21, a6}
    local u38 = React.useCallback(
        function(a1) -- Line: 39; upvalues: u21 (val), a6 (val); types: a1: string
            if u21 ~= nil then
                if a1 == "default" then
                    if u21.selectTier(a1) and a6 ~= nil and a6.onExit ~= nil then
                        a6.onExit()
                    end
                elseif a1 == "advanced"
                    and u21.selectTier(a1)
                    and a6 ~= nil
                    and a6.onExit ~= nil then
                    a6.onExit()
                end
            end
        end,
        v3
    )
    local v4 = {a4, a5}
    local u45 = React.useMemo(
        function() -- Line: 47; upvalues: a4 (val), a5 (val)
            local v1, v2
            local v3 = {}
            local v4 = {"default", "advanced"}
            local v5 = nil
            local v6 = nil

            for i, j in v4, v5, v6 do
                v1 = {id = j}
                v1.model = if j ~= "default" then "Advanced" else "Default"
                v2 = false

                if a4 == nil then
                    v2 = true

                    if j ~= "default" then
                        v2 = a5 ~= true
                    end
                end

                v1.isAvailable = v2
                v2 = true

                if a4 == nil then
                    v2 = a5 == true
                end

                v1.isAvailabilityConfirmed = v2

                if a4 ~= nil then
                    for k, n in a4.available do
                        if n.id == j then
                            v1.isAvailable = true
                            v1.rateMultiplier = n.rateMultiplier
                        end
                    end
                end

                table.insert(v3, v1)
            end

            return {options = v3}
        end,
        v4
    )

    return React.useMemo(
        function() -- Line: 69; upvalues: a3 (val), u31 (val), a6 (val), u45 (val), u38 (val)
            if a3 ~= nil then
                return a3
            end

            if u31 == nil then
                return nil
            end

            return {
                internalTesting = a6,
                data = u45,
                selectedId = u31.intendedTier,
                isDisabled = u31.isBusy,
                onSelect = u38,
            }
        end,
        {a3, u31, u38, u45, a6}
    )
end