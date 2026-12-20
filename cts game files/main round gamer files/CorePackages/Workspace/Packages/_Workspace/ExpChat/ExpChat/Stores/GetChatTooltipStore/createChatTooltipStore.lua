-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatTooltipStore.createChatTooltipStore
-- Decompile time: 9.04 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Display = require(Parent.Display)
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local createEffect = Signals.createEffect
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local GetChatStatusStore = require(script.Parent.Parent.GetChatStatusStore)
local GetPresetChatStore = require(script.Parent.Parent.GetPresetChatStore)
local promptsApi = require(script.Parent.promptsApi)
local u35 = {"GlobalChatTooltip", "PresetChatTooltip"}
local u38 = {isEligible = false, isDismissed = false, shouldShow = false}

return function()
    -- Line: 90
    -- upvalues: createSignal (val), createComputed (val), Display (val), GetChatStatusStore (val)
    -- upvalues: GetPresetChatStore (val), isUserChatEnabled (val), u38 (val), u35 (val), createEffect (val)
    -- upvalues: promptsApi (val)
    local v1, v2 = createSignal(false)
    local v3, v4 = createSignal(false)
    local u10, v5 = createSignal(false)
    local v6 = createComputed(function(a1) -- Line: 95; upvalues: Display (upval)
        return 720 <= Display.GetDisplayStore(a1).getViewportSize(a1).X
    end)
    local u17 = GetChatStatusStore(false)
    local u20 = GetPresetChatStore(false)
    local u21 = {}

    function u21.GlobalChatTooltip(a1) -- Line: 110; upvalues: isUserChatEnabled (upval), u17 (val), u10 (val)
        return isUserChatEnabled(u17.getChatStatus(a1)) and u10(a1)
    end

    function u21.PresetChatTooltip(a1) -- Line: 113; upvalues: u20 (val)
        return u20.getIsEnabled(a1) and u20.getAccessLevel(a1) == "Enabled"
    end

    local u24 = {}

    local function ensureTooltip(a1)
        -- Line: 123
        -- upvalues: u24 (val), createSignal (upval), u38 (upval), createComputed (upval)
        -- types: a1: string
        local v1 = u24[a1]

        if v1 then
            return v1
        end

        local u5, v2 = createSignal(u38)
        local v3 = {
            getEntry = u5,
            setEntry = v2,
            getIsEligible = createComputed(function(a1) -- Line: 134; upvalues: u5 (val)
                return u5(a1).isEligible
            end),
            getIsDismissed = createComputed(function(a1) -- Line: 137; upvalues: u5 (val)
                return u5(a1).isDismissed
            end),
            getShouldShow = createComputed(function(a1) -- Line: 140; upvalues: u5 (val)
                return u5(a1).shouldShow
            end),
        }
        u24[a1] = v3

        return v3
    end

    for i, j in u35 do
        ensureTooltip(j)
    end

    local function setField(a1, a2, a3) -- Line: 156; upvalues: ensureTooltip (val); types: a1: string, a2: string
        (ensureTooltip(a1)).setEntry(function(a1) -- Line: 158; upvalues: a2 (val), a3 (val)
            if a1[a2] == a3 then
                return a1
            end

            local v1 = table.clone(a1)
            v1[a2] = a3

            return v1
        end)
    end

    local function isTooltipValid(a1, a2) -- Line: 170; upvalues: u21 (val), u24 (val); types: a2: string
        local v1 = u21[a2]

        if v1 ~= nil and not v1(a1) then
            return false
        end

        local v2 = u24[a2]

        if v2 == nil then
            return false
        end

        local v3 = v2.getEntry(a1)

        return v3.isEligible and not v3.isDismissed
    end

    local u43, u44 = createSignal(nil)
    local v7 = createEffect(function(a1)
        -- Line: 197
        -- upvalues: u43 (val), u21 (val), u24 (val), u35 (upval), u44 (val)
        local isEligible_2, v1, v2, v3, v4, v5
        local v6 = u43(false)

        if v6 ~= nil then
            local isEligible
            v2 = u21[v6]

            if v2 == nil or v2(a1) then
                v3 = u24[v6]

                if v3 ~= nil then
                    local v7 = v3.getEntry(a1)
                    isEligible = v7.isEligible and not v7.isDismissed
                else
                    isEligible = false
                end
            else
                isEligible = false
            end

            if isEligible then
                return
            end
        end

        v2 = nil
        v3 = nil

        for i, j in u35, v2, v3 do
            v4 = u21[j]

            if v4 == nil or v4(a1) then
                v5 = u24[j]

                if v5 ~= nil then
                    v1 = v5.getEntry(a1)
                    isEligible_2 = v1.isEligible and not v1.isDismissed
                else
                    isEligible_2 = false
                end
            else
                isEligible_2 = false
            end

            if isEligible_2 then
                if v6 ~= j then
                    u44(j)
                end

                return
            end
        end

        if v6 ~= nil then
            u44(nil)
        end
    end)

    return {
        getIsChatWindowOpen = v1,
        setIsChatWindowOpen = v2,
        getIsChatInputBarVisible = v3,
        setIsChatInputBarVisible = v4,
        getIsScreenWideEnough = v6,
        setIsGlobalChatAvailable = v5,
        getActiveTooltipKey = u43,
        getIsEligible = function(a1) -- Line: 229; upvalues: ensureTooltip (val); types: a1: string
            return ensureTooltip(a1).getIsEligible
        end,
        setIsEligible = function(a1, a2) -- Line: 232; upvalues: ensureTooltip (val); types: a1: string, a2: boolean
            local setEntry = (ensureTooltip(a1)).setEntry
            local u6 = "isEligible"

            setEntry(function(a1) -- Line: 158; upvalues: u6 (val), a2 (val)
                if a1[u6] == a2 then
                    return a1
                end

                local v1 = table.clone(a1)
                v1[u6] = a2

                return v1
            end)
        end,
        getIsDismissed = function(a1) -- Line: 235; upvalues: ensureTooltip (val); types: a1: string
            return ensureTooltip(a1).getIsDismissed
        end,
        setIsDismissed = function(a1, a2) -- Line: 238; upvalues: ensureTooltip (val); types: a1: string, a2: boolean
            local setEntry = (ensureTooltip(a1)).setEntry
            local u6 = "isDismissed"

            setEntry(function(a1) -- Line: 158; upvalues: u6 (val), a2 (val)
                if a1[u6] == a2 then
                    return a1
                end

                local v1 = table.clone(a1)
                v1[u6] = a2

                return v1
            end)
        end,
        getShouldShow = function(a1) -- Line: 241; upvalues: ensureTooltip (val); types: a1: string
            return ensureTooltip(a1).getShouldShow
        end,
        setShouldShow = function(a1, a2) -- Line: 244; upvalues: ensureTooltip (val); types: a1: string, a2: boolean
            local setEntry = (ensureTooltip(a1)).setEntry
            local u6 = "shouldShow"

            setEntry(function(a1) -- Line: 158; upvalues: u6 (val), a2 (val)
                if a1[u6] == a2 then
                    return a1
                end

                local v1 = table.clone(a1)
                v1[u6] = a2

                return v1
            end)
        end,
        reportImpression = function(a1) -- Line: 247; upvalues: promptsApi (upval); types: a1: string
            promptsApi.reportImpression(a1)
        end,
        activeTooltipKeyEffect = v7,
    }
end