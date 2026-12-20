-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildPromptChipsStore.createBuildPromptChipsStore
-- Decompile time: 9.90 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Signals = require(Parent.Signals)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local PROMPT_CHIPS_STATUS = (require(script.Parent.promptChipsStatus)).PROMPT_CHIPS_STATUS

return function(a1)
    -- Line: 41
    -- upvalues: CreatorAgentChat (val), Signals (val), PROMPT_CHIPS_STATUS (val)
    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (val)
    -- types: a1: table?
    local requestSuggestions = if a1 == nil then
        CreatorAgentChat.requestBuildSuggestions
    else
        if a1.requestSuggestions == nil then
            CreatorAgentChat.requestBuildSuggestions
        else
            a1.requestSuggestions
    local u8, u9 = Signals.createSignal({})
    local u14, u15 = Signals.createSignal(PROMPT_CHIPS_STATUS.Idle)
    local u16 = nil
    local u17 = 0
    local u18 = nil

    local function cancel() -- Line: 56; upvalues: u17 (ref), u16 (ref)
        u17 = u17 + 1

        if u16 ~= nil then
            u16()

            u16 = nil
        end
    end

    local function cacheContinuation(a1, a2) -- Line: 64; upvalues: u18 (ref); types: a2: string
        if a1.cursor == nil then
            u18 = nil
            return
        end

        if a1.seed ~= nil then
            u18 = {prompt = a1.prompt or a2, seed = a1.seed, cursor = a1.cursor}
            return
        end

        warn("Build suggestions response has a cursor without a seed")

        u18 = nil
    end

    local function startRequest(a1, a2, a3)
        -- Line: 79
        -- upvalues: u17 (ref), u16 (ref), u15 (val), PROMPT_CHIPS_STATUS (upval), requestSuggestions (val)
        -- upvalues: Signals (upval)
        -- types: a2: function?, a3: function
        u17 = u17 + 1

        if u16 ~= nil then
            u16()

            u16 = nil
        end

        local v1 = u17

        if a2 ~= nil then
            a2()
        end

        u15(PROMPT_CHIPS_STATUS.Loading)

        local u21 = requestSuggestions(a1)
        local u22 = false
        local u28 = Signals.createEffect(function(a1) -- Line: 93; upvalues: u21 (val), u22 (ref), a3 (val)
            local v1 = u21.state(a1)

            if not u22 and v1.status ~= "pending" then
                u22 = true
                a3(v1.status == "succeeded", v1.result)
            end
        end)

        if v1 == u17 then
            function u16() -- Line: 107; upvalues: u28 (val), u21 (val)
                u28()
                u21.dispose()
            end

            return true
        end

        u28()
        u21.dispose()

        return false
    end

    return {
        getChips = u8,
        getStatus = u14,
        requestChips = function(a1, a2, a3)
            -- Line: 114
            -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), startRequest (val), u18 (ref), u9 (val)
            -- upvalues: cacheContinuation (val), u15 (val), PROMPT_CHIPS_STATUS (upval), u17 (ref), u16 (ref)
            -- upvalues: requestSuggestions (val), Signals (upval)
            -- types: a1: table, a2: function?, a3: function?
            if FFlagBuildFTUXChipInfiniteScroll then
                startRequest(
                    {
                        prompt = a1.prompt,
                        selectedChip = if a1.selectedChip == nil then nil else a1.selectedChip.value,
                    },
                    function() -- Line: 123; upvalues: u18 (upval), u9 (upval)
                        u18 = nil
                        u9({})
                    end,
                    function(a1_2, a2_2)
                        -- Line: 126
                        -- upvalues: cacheContinuation (upval), a1 (val), u9 (upval), u15 (upval)
                        -- upvalues: PROMPT_CHIPS_STATUS (upval), a2 (val), a3 (val)
                        if a1_2 and a2_2 ~= nil then
                            cacheContinuation(a2_2, a1.prompt)
                            u9(a2_2.chips)
                            u15(PROMPT_CHIPS_STATUS.Succeeded)

                            if a2_2.prompt ~= nil and a2 ~= nil then
                                a2(a2_2.prompt)
                            end

                            if a3 == nil then
                                return
                            end

                            a3(true)

                            return
                        end

                        u9({})
                        u15(PROMPT_CHIPS_STATUS.Failed)

                        if a3 ~= nil then
                            a3(false)
                        end
                    end
                )
                return
            end

            u17 = u17 + 1

            if u16 ~= nil then
                u16()

                u16 = nil
            end

            local v1 = u17
            u15(PROMPT_CHIPS_STATUS.Loading)

            local u42 = requestSuggestions({
                prompt = a1.prompt,
                selectedChip = if a1.selectedChip == nil then nil else a1.selectedChip.value,
            })
            local u43 = false
            local u51 = Signals.createEffect(function(a1)
                -- Line: 156
                -- upvalues: u42 (val), u43 (ref), u9 (upval), u15 (upval), PROMPT_CHIPS_STATUS (upval), a2 (val)
                -- upvalues: a3 (val)
                local v1 = u42.state(a1)

                if not u43 and v1.status ~= "pending" then
                    u43 = true
                    local result = v1.result

                    if v1.status == "succeeded" and result ~= nil then
                        u9(result.chips)
                        u15(PROMPT_CHIPS_STATUS.Succeeded)

                        if result.prompt ~= nil and a2 ~= nil then
                            a2(result.prompt)
                        end

                        if a3 == nil then
                            return
                        end

                        a3(true)

                        return
                    end

                    u9({})
                    u15(PROMPT_CHIPS_STATUS.Failed)

                    if a3 ~= nil then
                        a3(false)
                    end
                end
            end)

            if v1 == u17 then
                function u16() -- Line: 187; upvalues: u51 (val), u42 (val)
                    u51()
                    u42.dispose()
                end

                return
            end

            u51()
            u42.dispose()
        end,
        requestNextPage = function(a1)
            -- Line: 194
            -- upvalues: u18 (ref), u14 (val), PROMPT_CHIPS_STATUS (upval), startRequest (val), u8 (val)
            -- upvalues: cacheContinuation (val), u9 (val), u15 (val)
            -- types: a1: function?
            if u18 ~= nil and u14() ~= PROMPT_CHIPS_STATUS.Loading then
                local u6 = u18
                return (startRequest(
                    {prompt = u6.prompt, seed = u6.seed, cursor = u6.cursor},
                    nil,
                    function(a1_2, a2)
                        -- Line: 207
                        -- upvalues: u8 (upval), cacheContinuation (upval), u6 (val), u9 (upval), u15 (upval)
                        -- upvalues: PROMPT_CHIPS_STATUS (upval), a1 (val)
                        if a1_2 and a2 ~= nil then
                            local v1 = table.clone(u8())

                            for i, j in a2.chips do
                                table.insert(v1, j)
                            end

                            cacheContinuation(a2, u6.prompt)
                            u9(v1)
                        end

                        u15(PROMPT_CHIPS_STATUS.Succeeded)

                        if a1 ~= nil then
                            a1(a1_2 and a2 ~= nil)
                        end
                    end
                ))
            end

            return false
        end,
        reset = function()
            -- Line: 224
            -- upvalues: u17 (ref), u16 (ref), FFlagBuildFTUXChipInfiniteScroll (upval), u18 (ref), u9 (val), u15 (val)
            -- upvalues: PROMPT_CHIPS_STATUS (upval)
            u17 = u17 + 1

            if u16 ~= nil then
                u16()

                u16 = nil
            end

            if FFlagBuildFTUXChipInfiniteScroll then
                u18 = nil
            end

            u9({})
            u15(PROMPT_CHIPS_STATUS.Idle)
        end,
    }
end