-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.experimentOverride
-- Decompile time: 11.82 ms

local u5 = game:DefineFastFlag("DebugMyStatsExperienceAgentSpec", false)
local Parent = script:FindFirstAncestor("DataHydration").Parent
local Signals = require(Parent.Signals)

require(script.Parent.Types.acpSession)

local SharedFlags = require(Parent.SharedFlags)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset
local FFlagBuildExperienceAdvancedPreviewSpecs = SharedFlags.FFlagBuildExperienceAdvancedPreviewSpecs
local createSignal = Signals.createSignal

if FFlagDataHydrationAccountReset and u5 then
    createSignal = require(Parent.SignalsUtils).createSessionScopedSignal
end

local u34, u35 = createSignal({})
local u38, u39 = createSignal({})
local u40 = {}

local function u49(a1) -- Line: 29; upvalues: u40 (val)
    return u40
end

local function u50(a1) -- Line: 32
end

if FFlagDataHydrationAccountReset and u5 then
    local v1, v2 = createSignal({})
    u49 = v1
    u50 = v2
end

local function getState(a1, a2)
    -- Line: 41
    -- upvalues: u34 (val), FFlagBuildExperienceAdvancedPreviewSpecs (val)
    -- types: a1: string?
    local v1
    local v2 = {isSet = (if a1 == nil then nil else u34(a2 or false)[a1]) ~= nil}
    v2.specVersion = if v1 == nil then
        nil
    else
        if v1.specVersion ~= "" then v1.specVersion else nil
    v2.specName = if not FFlagBuildExperienceAdvancedPreviewSpecs then
        nil
    else
        if v1 == nil then nil else v1.specName

    return v2
end

local function writeDisplay(a1, a2, a3, a4)
    -- Line: 54
    -- upvalues: u34 (val), FFlagBuildExperienceAdvancedPreviewSpecs (val), u35 (val)
    -- types: a1: string, a2: string?
    local v1 = table.clone(u34(false))
    local v2 = table.clone(
        a3 or v1[a1] or {clientToolConfig = {mode = "exclude", tools = {}}}
    )
    v2.specVersion = if a2 == nil then
        ""
    else
        if a2 == "" then "" else if a2 ~= "latest" then a2 else ""

    if FFlagBuildExperienceAdvancedPreviewSpecs and a3 == nil then
        v2.specName = a4
    end

    v1[a1] = v2
    u35(v1)
end

local function setPendingFlag(a1, a2) -- Line: 68; upvalues: u38 (val), u39 (val); types: a1: string, a2: boolean
    local v1 = false

    if a1 ~= nil then
        v1 = u38(false)[a1] == true
    end

    if v1 == a2 then
        return
    end

    v1 = table.clone(u38(false))

    if not a2 then
        v1[a1] = nil
    else
        v1[a1] = true
    end

    u39(v1)
end

local u63 = 0

local function buildPromptPayload(a1)
    -- Line: 135
    -- upvalues: u34 (val), u49 (ref), FFlagBuildExperienceAdvancedPreviewSpecs (val)
    -- types: a1: string
    local v1 = table.clone(u34(false)[a1])

    if u49(false)[a1] == false then
        v1.specVersion = ""

        if FFlagBuildExperienceAdvancedPreviewSpecs then
            v1.specName = nil
        end
    end

    if FFlagBuildExperienceAdvancedPreviewSpecs
        and v1.specName == "build-on-mobile-advanced"
        and v1.specVersion == "" then
        v1.specVersion = "latest"
    end

    return v1
end

return {
    isEnabled = function() -- Line: 165; upvalues: u5 (val)
        return u5
    end,
    getKey = function(a1) -- Line: 84; types: a1: string?
        if a1 ~= nil and a1 ~= "" then
            return (("session:%*"):format(a1))
        end

        return nil
    end,
    selectInternal = function(a1, a2)
        -- Line: 154
        -- upvalues: getState (val), writeDisplay (val), u49 (ref), u50 (ref), u38 (val), u39 (val)
        -- types: a1: string, a2: boolean
        if not getState(a1).isSet then
            writeDisplay(a1, nil)
        end

        local v1 = table.clone(u49(false))
        v1[a1] = a2

        u50(v1)

        local v2 = false

        if a1 ~= nil then
            v2 = u38(false)[a1] == true
        end

        if v2 then
            return
        end

        v2 = table.clone(u38(false))
        v2[a1] = true

        u39(v2)
    end,
    getInternalSelection = function(a1, a2) -- Line: 170; upvalues: u49 (ref), getState (val); types: a1: string
        local v1
        local v2 = u49(a2)[a1]
        local v3 = getState(a1, a2)
        local v4 = {}

        if v2 == nil then
            v1 = true

            if v3.specVersion == nil then
                v1 = v3.specName == "build-on-mobile-advanced"
            end
        else
            v1 = v2
        end

        v4.isSelected = v1
        v4.previewHash = v3.specVersion
        v4.previewSpecName = v3.specName

        return v4
    end,
    hasInternalEdit = function(a1) -- Line: 184; upvalues: u49 (ref); types: a1: string?
        local v1 = false

        if a1 ~= nil then
            v1 = u49(false)[a1] ~= nil
        end

        return v1
    end,
    normalize = function(a1) -- Line: 37; types: a1: string?
        if a1 ~= nil and a1 ~= "" and a1 ~= "latest" then
            return a1
        end

        return ""
    end,
    createPendingKey = function() -- Line: 93; upvalues: u63 (ref)
        u63 = u63 + 1
        return (("pending:%*"):format(u63))
    end,
    getState = getState,
    getStateSignal = function(a1) -- Line: 190; upvalues: Signals (val), getState (val); types: a1: string?
        return Signals.createComputed(function(a1_2) -- Line: 191; upvalues: getState (upval), a1 (val)
            return (getState(a1, a1_2))
        end)
    end,
    get = function(a1) -- Line: 195; upvalues: getState (val); types: a1: string?
        return getState(a1, nil).specVersion
    end,
    has = function(a1) -- Line: 198; upvalues: getState (val); types: a1: string?
        return getState(a1, nil).isSet
    end,
    isPending = function(a1) -- Line: 50; upvalues: u38 (val); types: a1: string?
        local v1 = false

        if a1 ~= nil then
            v1 = u38(false)[a1] == true
        end

        return v1
    end,
    set = function(a1, a2, a3)
        -- Line: 98
        -- upvalues: writeDisplay (val), u38 (val), u39 (val)
        -- types: a1: string?, a2: string?
        if a1 == nil then
            return
        end

        writeDisplay(a1, a2, nil, a3)

        local v1 = false

        if a1 ~= nil then
            v1 = u38(false)[a1] == true
        end

        if v1 then
            return
        end

        v1 = table.clone(u38(false))
        v1[a1] = true

        u39(v1)
    end,
    hydrate = function(a1, a2, a3)
        -- Line: 108
        -- upvalues: u38 (val), u49 (ref), writeDisplay (val)
        -- types: a1: string?, a2: string?
        if a1 ~= nil then
            local v1 = false

            if a1 ~= nil then
                v1 = u38(false)[a1] == true
            end

            if not v1 and u49(false)[a1] == nil then
                writeDisplay(a1, a2, a3)
            end
        end
    end,
    clear = function(a1)
        -- Line: 115
        -- upvalues: u34 (val), u35 (val), u38 (val), u39 (val), u49 (ref), u50 (ref)
        -- types: a1: string?
        if a1 == nil then
            return
        end

        local v1 = table.clone(u34(false))
        v1[a1] = nil

        u35(v1)

        local v2 = false

        if a1 ~= nil then
            v2 = u38(false)[a1] == true
        end

        if v2 then
            v2 = table.clone(u38(false))
            v2[a1] = nil

            u39(v2)
        end

        v2 = table.clone(u49(false))
        v2[a1] = nil

        u50(v2)
    end,
    consumePending = function(a1) -- Line: 128; upvalues: u38 (val), u39 (val); types: a1: string?
        if a1 ~= nil then
            local v1 = false

            if a1 ~= nil then
                v1 = u38(false)[a1] == true
            end

            if v1 then
                v1 = false

                if a1 ~= nil then
                    v1 = u38(false)[a1] == true
                end

                if not v1 then
                    return
                end

                v1 = table.clone(u38(false))
                v1[a1] = nil

                u39(v1)
            end
        end
    end,
    move = function(a1, a2)
        -- Line: 206
        -- upvalues: u34 (val), u35 (val), u49 (ref), u50 (ref), u38 (val), u39 (val)
        -- types: a1: string?, a2: string?
        local v1 = u34(false)

        if a1 ~= nil and a2 ~= nil and v1[a1] ~= nil and a1 ~= a2 then
            local v2 = table.clone(v1)
            v2[a2] = v2[a1]
            v2[a1] = nil

            u35(v2)

            local v3 = table.clone(u49(false))
            v3[a2] = v3[a1]
            v3[a1] = nil

            u50(v3)

            local v4 = false

            if a1 ~= nil then
                v4 = u38(false)[a1] == true
            end

            local v5 = false

            if a1 ~= nil then
                v5 = u38(false)[a1] == true
            end

            if v5 then
                v5 = table.clone(u38(false))
                v5[a1] = nil

                u39(v5)
            end

            v5 = false

            if a2 ~= nil then
                v5 = u38(false)[a2] == true
            end

            if v5 == v4 then
                return
            end

            v5 = table.clone(u38(false))

            if not v4 then
                v5[a2] = nil
            else
                v5[a2] = true
            end

            u39(v5)
        end
    end,
    getExperiment = function(a1)
        -- Line: 225
        -- upvalues: getState (val), FFlagBuildExperienceAdvancedPreviewSpecs (val), u49 (ref), u5 (val)
        -- upvalues: buildPromptPayload (val)
        -- types: a1: string?
        local v1 = getState(a1, nil)
        local v2 = FFlagBuildExperienceAdvancedPreviewSpecs

        if v2 then
            v2 = false

            if v1.specName == "build-on-mobile-advanced" then
                v2 = u49(false)[a1] ~= false
            end
        end

        if not u5 then
            return nil
        end

        if v1.specVersion == nil and not v2 then
            return nil
        end

        return (buildPromptPayload(a1))
    end,
    getPromptExperiment = function(a1)
        -- Line: 239
        -- upvalues: getState (val), u5 (val), u38 (val), buildPromptPayload (val)
        -- types: a1: string?
        local v1 = getState(a1, nil)

        if u5 then
            local v2 = false

            if a1 ~= nil then
                v2 = u38(false)[a1] == true
            end

            if v2 and v1.isSet then
                return (buildPromptPayload(a1))
            end
        end

        return nil
    end,
}