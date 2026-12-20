-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatWindowStatusStore.createChatWindowStatusStore
-- Decompile time: 10.32 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local FFlagExpChatWindowStatusEventFixes = require(ExpChat.Flags.FFlagExpChatWindowStatusEventFixes)

return function() -- Line: 41; upvalues: createSignal (val), Signals (val), FFlagExpChatWindowStatusEventFixes (val)
    local u2, v1 = createSignal(0)
    local u6, v2 = createSignal(0)
    local u10, v3 = createSignal(0)
    local u14, v4 = createSignal(0)
    local u18, u19 = createSignal(0)
    local unknown, unknown_2 = createSignal("unknown")
    local unknown_3, unknown_4 = createSignal("unknown")
    local u28 = 0
    local u29 = 0
    local u30 = 0
    local u31 = 0
    local u34, u35 = createSignal({openDuration = 0, closedDuration = 0, textIdleDuration = 0, backgroundIdleDuration = 0})
    local u36 = nil

    local function getStateStartTime(a1)
        -- Line: 65
        -- upvalues: u10 (val), u14 (val), u6 (val), u2 (val)
        -- types: a1: string
        if a1 == "open" then
            return u10(false)
        end

        if a1 == "closed" then
            return u14(false)
        end

        if a1 == "textIdle" then
            return u6(false)
        end

        if a1 == "backgroundIdle" then
            return u2(false)
        end

        return 0
    end

    local function addDurationDelta(a1, a2)
        -- Line: 78
        -- upvalues: u10 (val), u14 (val), u6 (val), u2 (val), u35 (val)
        -- types: a1: string, a2: number
        if a1 == "unknown" then
            return
        end

        local u17 = a2
            - (if a1 ~= "open" then
                if a1 ~= "closed" then
                    if a1 ~= "textIdle" then
                        if a1 ~= "backgroundIdle" then 0 else u2(false)
                    else
                        u6(false)
                else
                    u14(false)
            else
                u10(false))

        if u17 <= 0 then
            return
        end

        u35(function(a1_2) -- Line: 88; upvalues: a1 (val), u17 (val)
            if a1 == "open" then
                return {
                    openDuration = a1_2.openDuration + u17,
                    closedDuration = a1_2.closedDuration,
                    textIdleDuration = a1_2.textIdleDuration,
                    backgroundIdleDuration = a1_2.backgroundIdleDuration,
                }
            end

            if a1 == "closed" then
                return {
                    openDuration = a1_2.openDuration,
                    closedDuration = a1_2.closedDuration + u17,
                    textIdleDuration = a1_2.textIdleDuration,
                    backgroundIdleDuration = a1_2.backgroundIdleDuration,
                }
            end

            if a1 == "textIdle" then
                return {
                    openDuration = a1_2.openDuration,
                    closedDuration = a1_2.closedDuration,
                    textIdleDuration = a1_2.textIdleDuration + u17,
                    backgroundIdleDuration = a1_2.backgroundIdleDuration,
                }
            end

            if a1 == "backgroundIdle" then
                return {
                    openDuration = a1_2.openDuration,
                    closedDuration = a1_2.closedDuration,
                    textIdleDuration = a1_2.textIdleDuration,
                    backgroundIdleDuration = a1_2.backgroundIdleDuration + u17,
                }
            end

            return a1_2
        end)
    end

    local v5 = Signals.createEffect(function(a1)
        -- Line: 124
        -- upvalues: u2 (val), u6 (val), u10 (val), u14 (val), unknown_4 (val), unknown (val), unknown_2 (val)
        -- upvalues: u19 (val)
        local v1 = u2(a1)
        local v2 = u6(a1)
        local v3 = u10(a1)
        local v4 = u14(a1)

        unknown_4(unknown(false))

        if v4 < v3 and v2 < v3 and v1 < v3 then
            unknown_2("open")
            u19(v3)

            return
        end

        if v2 < v4 and v1 < v4 then
            unknown_2("closed")
            u19(v4)

            return
        end

        if v1 < v2 then
            unknown_2("textIdle")
            u19(v2)

            return
        end

        if not (v1 > 0) then
            unknown_2("unknown")
            return
        end

        unknown_2("backgroundIdle")
        u19(v1)
    end)
    local v6 = Signals.createEffect(function(a1)
        -- Line: 154
        -- upvalues: unknown_3 (val), u18 (val), FFlagExpChatWindowStatusEventFixes (upval), u10 (val), u14 (val)
        -- upvalues: u6 (val), u2 (val), u35 (val), u28 (ref), u29 (ref), u30 (ref), u31 (ref)
        local u3 = unknown_3(a1)
        local v1 = u18(a1)

        if FFlagExpChatWindowStatusEventFixes then
            if u3 == "unknown" then
                return
            end

            local u23 = v1
                - (if u3 ~= "open" then
                    if u3 ~= "closed" then
                        if u3 ~= "textIdle" then
                            if u3 ~= "backgroundIdle" then 0 else u2(false)
                        else
                            u6(false)
                    else
                        u14(false)
                else
                    u10(false))

            if u23 <= 0 then
                return
            end

            u35(function(a1) -- Line: 88; upvalues: u3 (val), u23 (val)
                if u3 == "open" then
                    return {
                        openDuration = a1.openDuration + u23,
                        closedDuration = a1.closedDuration,
                        textIdleDuration = a1.textIdleDuration,
                        backgroundIdleDuration = a1.backgroundIdleDuration,
                    }
                end

                if u3 == "closed" then
                    return {
                        openDuration = a1.openDuration,
                        closedDuration = a1.closedDuration + u23,
                        textIdleDuration = a1.textIdleDuration,
                        backgroundIdleDuration = a1.backgroundIdleDuration,
                    }
                end

                if u3 == "textIdle" then
                    return {
                        openDuration = a1.openDuration,
                        closedDuration = a1.closedDuration,
                        textIdleDuration = a1.textIdleDuration + u23,
                        backgroundIdleDuration = a1.backgroundIdleDuration,
                    }
                end

                if u3 == "backgroundIdle" then
                    return {
                        openDuration = a1.openDuration,
                        closedDuration = a1.closedDuration,
                        textIdleDuration = a1.textIdleDuration,
                        backgroundIdleDuration = a1.backgroundIdleDuration + u23,
                    }
                end

                return a1
            end)

            return
        end

        if u3 == "open" then
            u28 = v1 - u10(a1)
        elseif u3 == "closed" then
            u29 = v1 - u14(a1)
        elseif u3 == "textIdle" then
            u30 = v1 - u6(a1)
        elseif u3 == "backgroundIdle" then
            u31 = v1 - u2(a1)
        end

        u35(function(a1) -- Line: 171; upvalues: u28 (upval), u29 (upval), u30 (upval), u31 (upval)
            return {
                openDuration = a1.openDuration + u28,
                closedDuration = a1.closedDuration + u29,
                textIdleDuration = a1.textIdleDuration + u30,
                backgroundIdleDuration = a1.backgroundIdleDuration + u31,
            }
        end)
    end)

    return {
        getBackgroundTimerStarted = u2,
        getTextTimerStarted = u6,
        getOpenTimerStarted = u10,
        getClosedTimerStarted = u14,
        getPreviousChatWindowStateTimerExpired = u18,
        getCurrentChatWindowState = unknown,
        getPreviousChatWindowState = unknown_3,
        getDurationUpdates = u34,
        setBackgroundTimerStarted = v1,
        setTextTimerStarted = v2,
        setOpenTimerStarted = v3,
        setClosedTimerStarted = v4,
        setPreviousChatWindowStateTimerExpired = u19,
        setCurrentChatWindowState = unknown_2,
        setPreviousChatWindowState = unknown_4,
        setDurationUpdates = u35,
        flushFinalDuration = function(a1)
            -- Line: 181
            -- upvalues: u36 (ref), unknown (val), u34 (val), u10 (val), u14 (val), u6 (val), u2 (val), u35 (val)
            -- types: a1: number?
            if u36 then
                return u36, false
            end

            local u6_2 = unknown(false)

            if u6_2 == "unknown" then
                return (u34(false)), false
            end

            local v1 = a1 or os.clock()

            if u6_2 ~= "unknown" then
                local u31 = v1
                    - (if u6_2 ~= "open" then
                        if u6_2 ~= "closed" then
                            if u6_2 ~= "textIdle" then
                                if u6_2 ~= "backgroundIdle" then 0 else u2(false)
                            else
                                u6(false)
                        else
                            u14(false)
                    else
                        u10(false))

                if not (u31 <= 0) then
                    u35(function(a1) -- Line: 88; upvalues: u6_2 (val), u31 (val)
                        if u6_2 == "open" then
                            return {
                                openDuration = a1.openDuration + u31,
                                closedDuration = a1.closedDuration,
                                textIdleDuration = a1.textIdleDuration,
                                backgroundIdleDuration = a1.backgroundIdleDuration,
                            }
                        end

                        if u6_2 == "closed" then
                            return {
                                openDuration = a1.openDuration,
                                closedDuration = a1.closedDuration + u31,
                                textIdleDuration = a1.textIdleDuration,
                                backgroundIdleDuration = a1.backgroundIdleDuration,
                            }
                        end

                        if u6_2 == "textIdle" then
                            return {
                                openDuration = a1.openDuration,
                                closedDuration = a1.closedDuration,
                                textIdleDuration = a1.textIdleDuration + u31,
                                backgroundIdleDuration = a1.backgroundIdleDuration,
                            }
                        end

                        if u6_2 == "backgroundIdle" then
                            return {
                                openDuration = a1.openDuration,
                                closedDuration = a1.closedDuration,
                                textIdleDuration = a1.textIdleDuration,
                                backgroundIdleDuration = a1.backgroundIdleDuration + u31,
                            }
                        end

                        return a1
                    end)
                end
            end

            local v2 = u34(false)
            u36 = v2

            return v2, true
        end,
        newStateEffect = v5,
        changingWindowStateEffect = v6,
    }
end