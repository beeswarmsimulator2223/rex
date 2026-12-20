-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.registry.ScopeActions
-- Decompile time: 7.56 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local FFlagWhatsNewCompleteOnOpenAction = require(WhatsNew.Flags.FFlagWhatsNewCompleteOnOpenAction)
local Signals = require(Parent.Signals)

require(WhatsNew.Types)

local function assertValidKey(a1) -- Line: 40; types: a1: string
    assert(a1 ~= "", "scope action key must be a non-empty string")
end

return {
    createScopeActions = function(a1) -- Line: 44; upvalues: Signals (val)
        local u1 = {_actions = {}, _openStateBindings = {}, _openStateDisposers = {}}

        if a1 ~= nil then
            local v1 = nil
            local v2 = nil

            for i, j in a1, v1, v2 do
                assert(i ~= "", "scope action key must be a non-empty string")

                u1._actions[i] = j
            end
        end

        local u29 = {}

        function u29.register(a1, a2, a3) -- Line: 60; upvalues: u1 (val); types: a1: table, a2: string
            assert(a2 ~= "", "scope action key must be a non-empty string")
            assert(u1._actions[a2] == nil, (("scope action already registered: %*"):format(a2)))

            u1._actions[a2] = a3
        end

        function u29.has(a1, a2) -- Line: 66; upvalues: u1 (val); types: a1: table, a2: string
            return u1._actions[a2] ~= nil
        end

        function u29.invoke(a1, a2) -- Line: 70; upvalues: u1 (val); types: a1: table, a2: string
            local v1 = u1._actions[a2]
            local v2 = ("unknown scope action key: %*"):format(a2)

            assert(v1 ~= nil, v2)
            v1()
        end

        function u29.getRegisteredKeys(a1) -- Line: 76; upvalues: u1 (val); types: a1: table
            local v1 = {}

            for i in u1._actions do
                table.insert(v1, i)
            end

            table.sort(v1)

            return v1
        end

        function u29.toMap(a1) -- Line: 85; upvalues: u1 (val); types: a1: table
            return (table.clone(u1._actions))
        end

        function u29.bindOpenState(a1, a2) -- Line: 90; upvalues: u1 (val); types: a1: table
            assert(a2.openActionKey ~= "", "scope action key must be a non-empty string")
            assert(a2.closeActionKey ~= "", "scope action key must be a non-empty string")
            assert(a2.getIsOpen ~= nil, "bindOpenState requires getIsOpen")
            assert(u1._actions[a2.openActionKey] ~= nil, (("bindOpenState openActionKey not registered: %*"):format(a2.openActionKey)))
            assert(u1._actions[a2.closeActionKey] ~= nil, (("bindOpenState closeActionKey not registered: %*"):format(a2.closeActionKey)))

            local v1 = nil
            local v2 = nil
            local v3 = a2

            for i, j in u1._openStateBindings, v1, v2 do
                assert(j.openActionKey ~= v3.openActionKey, (("open state already bound for openActionKey: %*"):format(v3.openActionKey)))
                assert(j.closeActionKey ~= v3.closeActionKey, (("open state already bound for closeActionKey: %*"):format(v3.closeActionKey)))
            end

            table.insert(u1._openStateBindings, v3)
        end

        function u29.stopOpenStateWiring(a1) -- Line: 117; upvalues: u1 (val); types: a1: table
            for i, j in u1._openStateDisposers do
                j()
            end

            table.clear(u1._openStateDisposers)
        end

        function u29.startOpenStateWiring(a1, a2)
            -- Line: 124
            -- upvalues: u29 (val), u1 (val), Signals (upval)
            -- types: a1: table
            u29:stopOpenStateWiring()

            for i, j in u1._openStateBindings do
                table.insert(
                    u1._openStateDisposers,
                    (Signals.createEffect(function(a1) -- Line: 129; upvalues: j (val), a2 (val)
                        local v1 = j.getIsOpen(a1)
                        a2.getRuntimeStateSignal(a1)

                        if v1 then
                            a2.notifyScopeOpened(j.openActionKey)
                            return
                        end

                        a2.notifyScopeClosed(j.closeActionKey)
                    end))
                )
            end
        end

        return u29
    end,
    collectRegistryActionKeys = function(a1) -- Line: 146; upvalues: FFlagWhatsNewCompleteOnOpenAction (val)
        local closeActionKey, openActionKey
        local u70 = {}
        local u73 = {}

        local function addKey(a1) -- Line: 150; upvalues: u70 (val), u73 (val); types: a1: string?
            if a1 ~= nil and a1 ~= "" and not u70[a1] then
                u70[a1] = true
                table.insert(u73, a1)
            end
        end

        local v1 = nil
        local v2 = nil
        local v3 = a1

        for i, j in a1.scopeTours, v1, v2 do
            openActionKey = j.openActionKey

            if openActionKey ~= nil and openActionKey ~= "" and not u70[openActionKey] then
                u70[openActionKey] = true
                table.insert(u73, openActionKey)
            end

            closeActionKey = j.closeActionKey

            if closeActionKey ~= nil and closeActionKey ~= "" and not u70[closeActionKey] then
                u70[closeActionKey] = true
                table.insert(u73, closeActionKey)
            end
        end

        if FFlagWhatsNewCompleteOnOpenAction then
            local completeOnOpenActionKey, completeOnOpenActionKey_2

            for k, n in v3.whatsNew do
                completeOnOpenActionKey_2 = n.completeOnOpenActionKey

                if completeOnOpenActionKey_2 ~= nil
                    and completeOnOpenActionKey_2 ~= ""
                    and not u70[completeOnOpenActionKey_2] then
                    u70[completeOnOpenActionKey_2] = true
                    table.insert(u73, completeOnOpenActionKey_2)
                end
            end

            for m, i5 in v3.onboarding do
                completeOnOpenActionKey = i5.completeOnOpenActionKey

                if completeOnOpenActionKey ~= nil
                    and completeOnOpenActionKey ~= ""
                    and not u70[completeOnOpenActionKey] then
                    u70[completeOnOpenActionKey] = true
                    table.insert(u73, completeOnOpenActionKey)
                end
            end
        end

        table.sort(u73)

        return u73
    end,
}