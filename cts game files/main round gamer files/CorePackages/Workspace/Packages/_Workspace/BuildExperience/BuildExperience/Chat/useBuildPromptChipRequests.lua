-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.useBuildPromptChipRequests
-- Decompile time: 14.23 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)
require(BuildExperience.Stores.GetBuildPromptChipsStore)

local promptChipsStatus = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FIntBuildPromptChipEditDebounceMs = require(BuildExperience.Flags.FIntBuildPromptChipEditDebounceMs)
local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)
local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local PROMPT_CHIPS_STATUS = promptChipsStatus.PROMPT_CHIPS_STATUS
local u43 = FIntBuildPromptChipEditDebounceMs / 1000

local function getChipClickParameters(a1, a2, a3) -- Line: 41; types: a2: string
    local v1 = a1.getChips()
    local v2 = table.find(v1, a3)

    return {
        chipText = a3.value,
        index = if v2 == nil then nil else tostring(v2),
        chipCount = tostring(#v1),
        hasPrompt = tostring(string.find(a2, "%S") ~= nil),
    }
end

local function createChipLoadCallback(a1, a2)
    -- Line: 56
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildFTUXChipInfiniteScroll (val)
    -- types: a2: boolean
    local u3 = os.clock()
    return function(a1_2)
        -- Line: 61
        -- upvalues: u3 (val), sendBuildExperienceEvent (upval), a1 (val), FFlagBuildFTUXChipInfiniteScroll (upval)
        -- upvalues: a2 (val)
        sendBuildExperienceEvent(
            "CHIP_LOAD",
            a1,
            {
                elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u3) * 1000))))),
                succeeded = tostring(a1_2),
                isContinuation = if not FFlagBuildFTUXChipInfiniteScroll then nil else tostring(a2),
            }
        )
    end
end

return function(a1, a2)
    -- Line: 71
    -- upvalues: React (val), FFlagBuildFTUXChipInfiniteScroll (val), sendBuildExperienceEvent (val)
    -- upvalues: PROMPT_CHIPS_STATUS (val), u43 (val), FFlagBuildExperienceEventContextTelemetry (val)
    -- upvalues: getChipClickParameters (val), FFlagBuildExperienceFTUXChipExhaustedTelemetry (val)
    -- types: a2: table
    local u39, v1, v2
    local isActive = a2.isActive
    local u6 = React.useRef(nil)
    local u10 = React.useRef(nil)
    local u14 = React.useRef(nil)
    local u18 = React.useRef(nil)
    local u22 = React.useRef(isActive)
    local telemetryGranularity = a2.telemetryGranularity
    local v3 = {a1, telemetryGranularity}
    local u30 = React.useCallback(
        function(a1_2, a2)
            -- Line: 81
            -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), a1 (val), telemetryGranularity (val)
            -- upvalues: sendBuildExperienceEvent (upval)
            -- types: a1_2: table, a2: function?
            if not FFlagBuildFTUXChipInfiniteScroll then
                local u14 = os.clock()
                a1.requestChips(
                    a1_2,
                    a2,
                    function(a1)
                        -- Line: 86
                        -- upvalues: u14 (val), sendBuildExperienceEvent (upval), telemetryGranularity (upval)
                        local v1 = math.max(0, (math.round(((os.clock()) - u14) * 1000)))
                        sendBuildExperienceEvent(
                            "CHIP_LOAD",
                            telemetryGranularity,
                            {elapsedMs = tostring(v1), succeeded = tostring(a1)}
                        )
                    end
                )

                return
            end

            local requestChips = a1.requestChips
            local u7 = telemetryGranularity
            local u9 = os.clock()
            local u10 = false

            requestChips(
                a1_2,
                a2,
                function(a1)
                    -- Line: 61
                    -- upvalues: u9 (val), sendBuildExperienceEvent (upval), u7 (val)
                    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u10 (val)
                    sendBuildExperienceEvent(
                        "CHIP_LOAD",
                        u7,
                        {
                            elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u9) * 1000))))),
                            succeeded = tostring(a1),
                            isContinuation = if not FFlagBuildFTUXChipInfiniteScroll then nil else tostring(u10),
                        }
                    )
                end
            )
        end,
        v3
    )

    if not FFlagBuildFTUXChipInfiniteScroll then
        u39 = nil
    else
        v1 = {a1, telemetryGranularity}
        u39 = React.useCallback(
            function(a1_2)
                -- Line: 99
                -- upvalues: telemetryGranularity (val), sendBuildExperienceEvent (upval)
                -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), a1 (val)
                -- types: a1_2: function
                local u1 = telemetryGranularity
                local u3 = os.clock()
                local u4 = true

                local function u5(a1)
                    -- Line: 61
                    -- upvalues: u3 (val), sendBuildExperienceEvent (upval), u1 (val)
                    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u4 (val)
                    sendBuildExperienceEvent(
                        "CHIP_LOAD",
                        u1,
                        {
                            elapsedMs = tostring((math.max(0, (math.round(((os.clock()) - u3) * 1000))))),
                            succeeded = tostring(a1),
                            isContinuation = if not FFlagBuildFTUXChipInfiniteScroll then nil else tostring(u4),
                        }
                    )
                end

                a1.requestNextPage(function(a1) -- Line: 101; upvalues: u5 (val), a1_2 (val)
                    u5(a1)
                    a1_2(a1)
                end)
            end,
            v1
        )
    end

    local u45 = React.useCallback(
        function() -- Line: 108; upvalues: u6 (val)
            local current = u6.current

            if current ~= nil then
                task.cancel(current)

                u6.current = nil
            end
        end,
        {}
    )
    local v4 = {a1, isActive, u45}

    React.useEffect(
        function()
            -- Line: 116
            -- upvalues: isActive (val), u22 (val), u45 (val), u10 (val), u14 (val), u18 (val), a1 (val)
            if isActive then
                u22.current = true
                return
            end

            u45()

            u10.current = nil
            u14.current = nil
            u18.current = nil

            if u22.current then
                u22.current = false
                a1.reset()
            end
        end,
        v4
    )

    local useEffect_2 = React.useEffect
    v4 = {a1, isActive, a2.sessionKey, a2.shouldRequestInitialChips, u45, u30}

    useEffect_2(
        function()
            -- Line: 136
            -- upvalues: isActive (val), u18 (val), a2 (val), u45 (val), u10 (val), u14 (val), a1 (val), u30 (val)
            if not isActive then
                return
            end

            if u18.current ~= nil and u18.current ~= a2.sessionKey then
                u45()

                u10.current = nil
                u14.current = nil

                a1.reset()
            end

            u18.current = a2.sessionKey

            if not a2.shouldRequestInitialChips or u14.current == a2.sessionKey then
                return
            end

            u45()

            u14.current = a2.sessionKey
            u10.current = ""

            u30({prompt = ""})
        end,
        v4
    )

    v4 = {a1, u45}
    React.useEffect(
        function() -- Line: 172; upvalues: u45 (val), u10 (val), u14 (val), u18 (val), u22 (val), a1 (val)
            return function()
                -- Line: 173
                -- upvalues: u45 (upval), u10 (upval), u14 (upval), u18 (upval), u22 (upval), a1 (upval)
                u45()

                u10.current = nil
                u14.current = nil
                u18.current = nil
                u22.current = false

                a1.reset()
            end
        end,
        v4
    )

    v4 = {a1, isActive, u45, u30, telemetryGranularity}
    v1 = React.useCallback(
        function(a1_2)
            -- Line: 183
            -- upvalues: isActive (val), u45 (val), u10 (val), a1 (val), PROMPT_CHIPS_STATUS (upval), u6 (val)
            -- upvalues: u43 (upval), sendBuildExperienceEvent (upval), telemetryGranularity (val), u30 (val)
            -- types: a1_2: string
            if not isActive then
                return
            end

            u45()

            local u8 = string.match(a1_2, "^%s*(.-)%s*$") or ""

            if u8 == u10.current then
                local v1 = a1.getStatus()

                if v1 ~= PROMPT_CHIPS_STATUS.Idle and v1 ~= PROMPT_CHIPS_STATUS.Failed then
                    return
                end
            end

            u6.current = task.delay(
                u43,
                function()
                    -- Line: 200
                    -- upvalues: u6 (upval), u10 (upval), u8 (val), sendBuildExperienceEvent (upval)
                    -- upvalues: telemetryGranularity (upval), u30 (upval)
                    u6.current = nil
                    u10.current = u8

                    sendBuildExperienceEvent("CHIP_PROMPT_EDIT", telemetryGranularity)
                    u30({prompt = u8})
                end
            )
        end,
        v4
    )
    local v5 = {
        isActive,
        u45,
        u30,
        telemetryGranularity,
        if not FFlagBuildExperienceEventContextTelemetry then nil else a1,
    }
    local v6 = React.useCallback(
        function(a1_2, a2, a3)
            -- Line: 212
            -- upvalues: isActive (val), u45 (val), u10 (val), sendBuildExperienceEvent (upval)
            -- upvalues: telemetryGranularity (val), FFlagBuildExperienceEventContextTelemetry (upval)
            -- upvalues: getChipClickParameters (upval), a1 (val), u30 (val)
            -- types: a1_2: string, a3: function?
            if not isActive then
                return
            end

            u45()

            u10.current = nil
            sendBuildExperienceEvent("CHIP_CLICK", telemetryGranularity, if not FFlagBuildExperienceEventContextTelemetry then nil else getChipClickParameters(a1, a1_2, a2))

            u30(
                {prompt = a1_2, selectedChip = a2},
                a3
            )
        end,
        v5
    )

    if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
        v2 = {isActive, telemetryGranularity, u39}
        v4 = React.useCallback(
            function(a1)
                -- Line: 241
                -- upvalues: isActive (val), FFlagBuildExperienceFTUXChipExhaustedTelemetry (upval)
                -- upvalues: sendBuildExperienceEvent (upval), telemetryGranularity (val)
                -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u39 (val)
                -- types: a1: function
                if isActive then
                    if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
                        sendBuildExperienceEvent("CHIP_EXHAUSTED", telemetryGranularity)
                    end

                    if FFlagBuildFTUXChipInfiniteScroll and u39 ~= nil then
                        u39(a1)
                    end
                end
            end,
            v2
        )
    elseif not FFlagBuildFTUXChipInfiniteScroll then
        v4 = nil
    else
        v2 = {isActive, telemetryGranularity, u39}
        v4 = React.useCallback(
            function(a1)
                -- Line: 241
                -- upvalues: isActive (val), FFlagBuildExperienceFTUXChipExhaustedTelemetry (upval)
                -- upvalues: sendBuildExperienceEvent (upval), telemetryGranularity (val)
                -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u39 (val)
                -- types: a1: function
                if isActive then
                    if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
                        sendBuildExperienceEvent("CHIP_EXHAUSTED", telemetryGranularity)
                    end

                    if FFlagBuildFTUXChipInfiniteScroll and u39 ~= nil then
                        u39(a1)
                    end
                end
            end,
            v2
        )
    end

    return {requestChipsForEdit = v1, requestChipsForSelection = v6, onChipExhausted = v4}
end