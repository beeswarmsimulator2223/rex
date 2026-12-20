-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.usePresetAutocompleteAnalytics
-- Decompile time: 9.72 ms

local HttpService = game:GetService("HttpService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local Constants = require(ExpChat.PresetChat.Constants)
local PresetSearch = require(ExpChat.Autocomplete.PresetSearch)
local getEnableChatInputBarConfigurationAutocompleteEnabled = require(ExpChat.Flags.getEnableChatInputBarConfigurationAutocompleteEnabled)
local ExtendedStandardizedFields = Constants.Analytics.ExtendedStandardizedFields
local u35 = {}

return function(a1)
    -- Line: 74
    -- upvalues: u35 (val), getEnableChatInputBarConfigurationAutocompleteEnabled (val), React (val)
    -- upvalues: ExpChatShared (val), Constants (val), HttpService (val), ExtendedStandardizedFields (val)
    -- upvalues: PresetSearch (val), GetPresetChatStore (val)
    -- types: a1: table
    local autocompleteDropdownReducer = a1.autocompleteDropdownReducer
    local results = if autocompleteDropdownReducer == nil then
        u35
    else
        autocompleteDropdownReducer.results
    local activated = false

    if autocompleteDropdownReducer ~= nil then
        activated = autocompleteDropdownReducer.activated

        if activated then
            activated = false

            if autocompleteDropdownReducer.autocompleteType == "presets" then
                activated = false

                if #results > 0 then
                    activated = a1.isFocused

                    if activated then
                        activated = false

                        if a1.autocompleteEnabled == true then
                            activated = getEnableChatInputBarConfigurationAutocompleteEnabled()
                        end
                    end
                end
            end
        end
    end

    local u22 = React.useRef(nil)
    local u26 = React.useRef({})
    local u30 = React.useRef({})
    local u34 = React.useRef({})
    local u38 = React.useRef(nil)
    local u43 = React.useCallback(
        function()
            -- Line: 103
            -- upvalues: u22 (val), u34 (val), u26 (val), u38 (val), u30 (val), ExpChatShared (upval), Constants (upval)
            -- upvalues: HttpService (upval), ExtendedStandardizedFields (upval)
            local v1
            local current = u22.current

            if current == nil then
                return
            end

            local v2 = {}

            for i, j in u34.current do
                v2[j] = i - 1
            end

            local v3 = {}
            local v4 = nil
            local v5 = nil

            for k, n in u26.current, v4, v5 do
                v1 = v2[n]
                table.insert(
                    v3,
                    {
                        preset_id = n,
                        index = if v1 == nil then -1 else v1,
                        click = if u38.current ~= n then 0 else 1,
                    }
                )
            end

            u22.current = nil
            u26.current = {}
            u30.current = {}
            u34.current = {}
            u38.current = nil

            ExpChatShared.Analytics:TelemetryLogEvent(
                ExpChatShared.Analytics.ExpChatPresetActionConfig,
                {
                    event_type = Constants.Analytics.EventTypes.Dismiss,
                    component = Constants.Analytics.Components.AutocompleteDropdown,
                    autocomplete_session_id = current,
                    preset_items = HttpService:JSONEncode(v3),
                },
                ExtendedStandardizedFields
            )
        end,
        {}
    )
    local v1 = React.useCallback(
        function(a1)
            -- Line: 150
            -- upvalues: u22 (val), PresetSearch (upval), GetPresetChatStore (upval), u38 (val)
            -- types: a1: string
            if u22.current == nil then
                return
            end

            local v1 = PresetSearch.getPresetIdForValue(GetPresetChatStore(false), a1)

            if v1 == nil then
                return
            end

            u38.current = v1
        end,
        {}
    )
    local v2 = {activated, results}

    React.useEffect(
        function()
            -- Line: 163
            -- upvalues: activated (val), GetPresetChatStore (upval), results (val), PresetSearch (upval), u30 (val)
            -- upvalues: u26 (val), u34 (val)
            local v1

            if not activated then
                return
            end

            local v2 = GetPresetChatStore(false)
            local v3 = {}

            for i, j in results do
                v1 = PresetSearch.getPresetIdForValue(v2, j)

                if v1 ~= nil then
                    table.insert(v3, v1)

                    if not u30.current[v1] then
                        u30.current[v1] = true
                        table.insert(u26.current, v1)
                    end
                end
            end

            u34.current = v3
        end,
        v2
    )

    v2 = {activated, u43}
    React.useEffect(
        function()
            -- Line: 183
            -- upvalues: activated (val), u43 (val), u22 (val), HttpService (upval), ExpChatShared (upval)
            -- upvalues: Constants (upval), ExtendedStandardizedFields (upval)
            if not activated then
                u43()
                return
            end

            if u22.current ~= nil then
                return
            end

            local v1 = HttpService:GenerateGUID(false)
            u22.current = v1

            ExpChatShared.Analytics:TelemetryLogEvent(
                ExpChatShared.Analytics.ExpChatPresetActionConfig,
                {
                    event_type = Constants.Analytics.EventTypes.Show,
                    component = Constants.Analytics.Components.AutocompleteDropdown,
                    autocomplete_session_id = v1,
                },
                ExtendedStandardizedFields
            )
        end,
        v2
    )

    v2 = {u43}
    React.useEffect(
        function() -- Line: 205; upvalues: u43 (val)
            return function() -- Line: 206; upvalues: u43 (upval)
                u43()
            end
        end,
        v2
    )

    return {recordPresetChosen = v1}
end