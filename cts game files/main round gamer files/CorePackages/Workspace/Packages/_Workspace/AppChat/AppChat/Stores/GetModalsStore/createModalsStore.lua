-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetModalsStore.createModalsStore
-- Decompile time: 7.93 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)

require(Parent.Signals)

local SignalsExperimental = require(Parent.SignalsExperimental)
local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal
local Logger = require(AppChat.Logger)
local FFlagEnableAEGIS2AppChatConversationBanner = (require(Parent.SharedFlags)).FFlagEnableAEGIS2AppChatConversationBanner
local ModalSequence = AppChatNetworking.Constants.ModalSequence

local function withEntry(a1, a2, a3) -- Line: 44; types: a1: table, a2: string
    local v1 = table.clone(a1)
    v1[a2] = a3

    return v1
end

local function withoutEntry(a1, a2) -- Line: 50; types: a1: table, a2: string
    if a1[a2] == nil then
        return a1
    end

    local v1 = table.clone(a1)
    v1[a2] = nil

    return v1
end

local function withMovedEntry(a1, a2, a3) -- Line: 59; types: a1: table, a2: string, a3: string
    local v1 = a1[a2]

    if v1 ~= nil and a2 ~= a3 then
        local v2 = table.clone(a1)
        v2[a3] = v1
        v2[a2] = nil

        return v2
    end

    return a1
end

return function()
    -- Line: 70
    -- upvalues: createSessionScopedSignal (val), ModalSequence (val), FFlagEnableAEGIS2AppChatConversationBanner (val)
    -- upvalues: Logger (val), SignalsExperimental (val)
    local v1, u3 = createSessionScopedSignal(nil)
    local u6, u7 = createSessionScopedSignal({})
    local u10, u11 = createSessionScopedSignal({})
    local u14, u15 = createSessionScopedSignal({})
    local u18, u19 = createSessionScopedSignal({})

    return {
        getChatLandingModal = v1,
        getConversationTopModals = u6,
        getConversationOverlays = u10,
        getPendingStateModals = u14,
        getConversationBottomModals = u18,
        setChatLandingModal = u3,
        setConversationTopModal = function(a1, a2) -- Line: 82; upvalues: u7 (val), u6 (val); types: a1: string
            local v1 = table.clone((u6(false)))
            v1[a1] = a2

            u7(v1)
        end,
        setConversationOverlay = function(a1, a2) -- Line: 89; upvalues: u11 (val), u10 (val); types: a1: string
            local v1 = table.clone((u10(false)))
            v1[a1] = a2

            u11(v1)
        end,
        setPendingStateModal = function(a1, a2) -- Line: 96; upvalues: u15 (val), u14 (val); types: a1: string
            local v1 = table.clone((u14(false)))
            v1[a1] = a2

            u15(v1)
        end,
        setConversationBottomModal = function(a1, a2) -- Line: 100; upvalues: u19 (val), u18 (val); types: a1: string
            local v1 = table.clone((u18(false)))
            v1[a1] = a2

            u19(v1)
        end,
        dismissedChatModal = function(a1, a2)
            -- Line: 107
            -- upvalues: ModalSequence (upval), u11 (val), u10 (val), u7 (val), u6 (val)
            -- types: a2: string?
            local v1, v2, v3

            if not a2 then
                return
            end

            if a1 == ModalSequence.ConversationOverlay then
                v2 = u10(false)

                if v2[a2] ~= nil then
                    v3 = table.clone(v2)
                    v3[a2] = nil
                    v1 = v3
                else
                    v1 = v2
                end

                u11(v1)

                return
            end

            if a1 == ModalSequence.ConversationTopModal then
                v2 = u6(false)

                if v2[a2] ~= nil then
                    v3 = table.clone(v2)
                    v3[a2] = nil
                    v1 = v3
                else
                    v1 = v2
                end

                u7(v1)
            end
        end,
        dismissedAllConversationModalsForSequence = function(a1)
            -- Line: 118
            -- upvalues: FFlagEnableAEGIS2AppChatConversationBanner (upval), ModalSequence (upval), Logger (upval)
            -- upvalues: u19 (val)
            if FFlagEnableAEGIS2AppChatConversationBanner and a1 == ModalSequence.ConversationBottomModal then
                Logger:debug("Removing all modals of sequence:ConversationBottomModal from the store")
                u19({})

                return
            end

            Logger:warning((("DismissedAllConversationModalsForSequence received unsupported modal sequence: %* "):format(a1)))
        end,
        removedConversation = function(a1)
            -- Line: 129
            -- upvalues: SignalsExperimental (upval), u7 (val), u6 (val), u15 (val), u14 (val), u19 (val), u18 (val)
            -- types: a1: string?
            if not a1 then
                return
            end

            SignalsExperimental.batch(function()
                -- Line: 133
                -- upvalues: u7 (upval), u6 (upval), a1 (val), u15 (upval), u14 (upval), u19 (upval), u18 (upval)
                local v1, v2
                local v3 = u7
                local v4 = u6(false)

                if v4[a1] ~= nil then
                    v2 = table.clone(v4)
                    v2[a1] = nil
                    v1 = v2
                else
                    v1 = v4
                end

                v3(v1)

                v3 = u15
                v4 = u14(false)

                if v4[a1] ~= nil then
                    v2 = table.clone(v4)
                    v2[a1] = nil
                    v1 = v2
                else
                    v1 = v4
                end

                v3(v1)

                v3 = u19
                v4 = u18(false)

                if v4[a1] ~= nil then
                    v2 = table.clone(v4)
                    v2[a1] = nil
                    v1 = v2
                else
                    v1 = v4
                end

                v3(v1)
            end)
        end,
        friendConversationCreated = function(a1, a2)
            -- Line: 140
            -- upvalues: SignalsExperimental (upval), u7 (val), u6 (val), u11 (val), u10 (val), u19 (val), u18 (val)
            -- types: a1: string?, a2: string?
            if a1 and a2 then
                SignalsExperimental.batch(function()
                    -- Line: 144
                    -- upvalues: u7 (upval), u6 (upval), a1 (val), a2 (val), u11 (upval), u10 (upval), u19 (upval)
                    -- upvalues: u18 (upval)
                    local v1, v2
                    local v3 = u7
                    local v4 = u6(false)
                    local v5 = v4[a1]

                    if v5 == nil then
                        v1 = v4
                    elseif a1 ~= a2 then
                        v2 = table.clone(v4)
                        v2[a2] = v5
                        v2[a1] = nil
                        v1 = v2
                    else
                        v1 = v4
                    end

                    v3(v1)

                    v3 = u11
                    v4 = u10(false)
                    v5 = v4[a1]

                    if v5 == nil then
                        v1 = v4
                    elseif a1 ~= a2 then
                        v2 = table.clone(v4)
                        v2[a2] = v5
                        v2[a1] = nil
                        v1 = v2
                    else
                        v1 = v4
                    end

                    v3(v1)

                    v3 = u19
                    v4 = u18(false)
                    v5 = v4[a1]

                    if v5 == nil then
                        v1 = v4
                    elseif a1 ~= a2 then
                        v2 = table.clone(v4)
                        v2[a2] = v5
                        v2[a1] = nil
                        v1 = v2
                    else
                        v1 = v4
                    end

                    v3(v1)
                end)
            end
        end,
        reset = function()
            -- Line: 157
            -- upvalues: SignalsExperimental (upval), u3 (val), u7 (val), u11 (val), u15 (val), u19 (val)
            SignalsExperimental.batch(function()
                -- Line: 158
                -- upvalues: u3 (upval), u7 (upval), u11 (upval), u15 (upval), u19 (upval)
                u3(nil)
                u7({})
                u11({})
                u15({})
                u19({})
            end)
        end,
    }
end