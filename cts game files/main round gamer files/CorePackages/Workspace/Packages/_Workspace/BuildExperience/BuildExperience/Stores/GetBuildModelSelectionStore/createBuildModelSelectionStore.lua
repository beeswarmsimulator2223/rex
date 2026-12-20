-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildModelSelectionStore.createBuildModelSelectionStore
-- Decompile time: 9.08 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local SignalsUtils = require(Parent.SignalsUtils)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore

return function(a1)
    -- Line: 49
    -- upvalues: LocalUserIdStore (val), SignalsUtils (val), Signals (val)
    -- types: a1: number?
    local function createAccount() -- Line: 50; upvalues: a1 (val), LocalUserIdStore (upval)
        local v1 = {}
        local v2 = if a1 == nil then LocalUserIdStore.getCurrentUserId(false) else tostring(a1)
        v1.userId = v2
        v1.entries = {}

        return v1
    end

    local u5, u6 = SignalsUtils.createSessionScopedSignal(createAccount)
    local u7 = 0

    local function isAuthenticated(a1) -- Line: 62; types: a1: table
        return 0 < (tonumber(a1.userId) or 0)
    end

    local function createEntry(a1, a2)
        -- Line: 66
        -- upvalues: Signals (upval), u5 (val)
        -- types: a1: table, a2: string
        local u5_2, u6 = Signals.createSignal({intendedTier = "default"})
        local u11 = Signals.createComputed(
            function(a1) -- Line: 70; upvalues: u5_2 (val)
                local v1 = u5_2(a1)
                return table.freeze({intendedTier = v1.intendedTier, isBusy = v1.lock ~= nil})
            end,
            function(a1, a2) -- Line: 76; types: a1: table, a2: table
                local v1 = false

                if a1.intendedTier == a2.intendedTier then
                    v1 = a1.isBusy == a2.isBusy
                end

                return v1
            end
        )
        local u13 = false
        local u17, u18 = Signals.createSignal(true)

        local function isCurrent(a1_2) -- Line: 83; upvalues: u5 (upval), a1 (val), u17 (val)
            local v1 = false

            if (u5(a1_2)) == a1 then
                v1 = u17(a1_2)
            end

            return v1
        end

        return {
            retainers = 0,
            discardRequested = false,
            identity = a2,
            invalidate = function() -- Line: 133; upvalues: u18 (val)
                u18(false)
            end,
            entry = {
                getSelection = function(a1_2) -- Line: 137; upvalues: u5 (upval), a1 (val), u17 (val), u11 (val)
                    local v1 = false

                    if (u5(a1_2)) == a1 then
                        v1 = u17(a1_2)
                    end

                    if v1 then
                        return (u11(a1_2))
                    end

                    return nil
                end,
                selectTier = function(a1_2)
                    -- Line: 87
                    -- upvalues: u5 (upval), a1 (val), u17 (val), u5_2 (val), u6 (val), u13 (ref)
                    -- types: a1_2: string
                    local v1 = false

                    if (u5(nil)) == a1 then
                        v1 = u17(nil)
                    end

                    if v1 and u5_2(false).lock == nil then
                        if a1_2 ~= "default" and a1_2 ~= "advanced" then
                            return false
                        end

                        u6({intendedTier = a1_2})

                        u13 = true

                        return true
                    end

                    return false
                end,
                restoreTier = function(a1_2)
                    -- Line: 96
                    -- upvalues: u5 (upval), a1 (val), u17 (val), u13 (ref), u5_2 (val), u6 (val)
                    -- types: a1_2: string
                    local v1 = false

                    if (u5(nil)) == a1 then
                        v1 = u17(nil)
                    end

                    if v1 and not u13 then
                        if a1_2 ~= "default" and a1_2 ~= "advanced" then
                            return false
                        end

                        u13 = true
                        v1 = table.clone(u5_2(false))
                        v1.intendedTier = a1_2

                        u6(v1)

                        return true
                    end

                    return false
                end,
                acquireLock = function() -- Line: 108; upvalues: u5 (upval), a1 (val), u17 (val), u5_2 (val), u6 (val)
                    local v1 = false

                    if (u5(nil)) == a1 then
                        v1 = u17(nil)
                    end

                    if v1 and u5_2(false).lock == nil then
                        v1 = table.freeze({})
                        local v2 = table.clone(u5_2(false))
                        v2.lock = v1

                        u6(v2)

                        return v1
                    end

                    return nil
                end,
                releaseLock = function(a1_2)
                    -- Line: 119
                    -- upvalues: u5 (upval), a1 (val), u17 (val), u5_2 (val), u6 (val)
                    -- types: a1_2: table
                    local v1 = false

                    if (u5(nil)) == a1 then
                        v1 = u17(nil)
                    end

                    if v1 and u5_2(false).lock ~= nil and u5_2(false).lock == a1_2 then
                        v1 = table.clone(u5_2(false))
                        v1.lock = nil

                        u6(v1)

                        return true
                    end

                    return false
                end,
            },
        }
    end

    local function discardDraft(a1) -- Line: 196; upvalues: u5 (val); types: a1: string
        local v1 = u5(false)
        local v2 = v1.entries[a1]

        if v2 == nil then
            return false
        end

        if 0 < v2.retainers then
            v2.discardRequested = true
            return true
        end

        if v2.identity == a1 and v2.createdUniverseId ~= nil then
            local createdUniverseId = v2.createdUniverseId
            local v3 = u5(false)
            local v4 = v3.entries[a1]

            if v4 ~= nil and not (createdUniverseId <= 0) then
                local v5 = ("universe:%*"):format(createdUniverseId)

                if v4.identity == a1 then
                    if v3.entries[v5] == nil then
                        v4.identity = v5
                        v3.entries[v5] = v4
                    end
                elseif v4.identity == v5 then
                end
            end
        end

        v1.entries[a1] = nil

        if v2.identity == a1 then
            v2.invalidate()
        end

        return true
    end

    return {
        getUniverse = function(a1, a2) -- Line: 149; upvalues: u5 (val), createEntry (val); types: a1: number
            local v1 = u5(a2)
            local v2 = 0 < (tonumber(v1.userId) or 0)

            if v2 and not (a1 <= 0) then
                v2 = ("universe:%*"):format(a1)

                if v1.entries[v2] == nil then
                    v1.entries[v2] = (createEntry(v1, v2))
                end

                return v1.entries[v2].entry
            end

            return nil
        end,
        getDraft = function(a1, a2) -- Line: 161; upvalues: u5 (val); types: a1: string
            local v1 = u5(a2).entries[a1]

            if v1 ~= nil then
                return v1.entry
            end

            return nil
        end,
        createDraft = function() -- Line: 166; upvalues: u5 (val), u7 (ref), createEntry (val)
            local v1 = u5(false)

            if not (0 < (tonumber(v1.userId) or 0)) then
                return nil
            end

            u7 = u7 + 1
            local v2 = ("draft:%*"):format(u7)
            v1.entries[v2] = (createEntry(v1, v2))

            return v2
        end,
        retainDraftForCreation = function(a1) -- Line: 216; upvalues: u5 (val), discardDraft (val); types: a1: string
            local u3 = u5(false)
            local u5_2 = u3.entries[a1]

            if u5_2 == nil then
                return nil
            end

            u5_2.retainers = u5_2.retainers + 1
            local u9 = false

            return function(a1_2)
                -- Line: 224
                -- upvalues: u9 (ref), u5_2 (val), u5 (upval), u3 (val), discardDraft (upval), a1 (val)
                -- types: a1_2: number?
                if u9 then
                    return
                end

                u9 = true
                u5_2.retainers = u5_2.retainers - 1

                if (u5(false)) == u3 then
                    if a1_2 ~= nil then
                        u5_2.createdUniverseId = a1_2
                    end

                    if u5_2.retainers == 0 and u5_2.discardRequested then
                        discardDraft(a1)
                    end
                end
            end
        end,
        promoteDraft = function(a1, a2) -- Line: 177; upvalues: u5 (val); types: a1: string, a2: number
            local v1 = u5(false)
            local v2 = v1.entries[a1]

            if v2 ~= nil and not (a2 <= 0) then
                local v3 = ("universe:%*"):format(a2)

                if v2.identity ~= a1 then
                    return v2.identity == v3
                end

                if v1.entries[v3] ~= nil then
                    return false
                end

                v2.identity = v3
                v1.entries[v3] = v2

                return true
            end

            return false
        end,
        discardDraft = discardDraft,
        reset = function() -- Line: 249; upvalues: u6 (val), createAccount (val)
            u6((createAccount()))
        end,
    }
end