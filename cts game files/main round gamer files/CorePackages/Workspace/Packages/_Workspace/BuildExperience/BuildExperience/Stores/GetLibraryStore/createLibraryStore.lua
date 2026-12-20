-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetLibraryStore.createLibraryStore
-- Decompile time: 6.55 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.React)
require(BuildExperience.Chat.chatTypes)

local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)
require(BuildExperience.Components.ModelPicker.ModelPickerTypes)
require(BuildExperience.PromptQueue.PromptQueueUiTypes)
require(BuildExperience.Components.Chat.createComposerDictationTelemetry)

return function() -- Line: 126; upvalues: Signals (val), SignalsReact (val), GetPlayButtonStore (val)
    local u3, v1 = Signals.createSignal(false)
    local v2, v3 = Signals.createSignal(nil)
    local v4, v5 = Signals.createSignal(nil)
    local v6, v7 = Signals.createSignal(nil)
    local v8, v9 = Signals.createSignal(false)
    local v10, v11 = Signals.createSignal(false)
    local u30 = nil
    local v12, u35 = Signals.createSignal(nil)
    local u39, u40 = Signals.createSignal(nil)
    local v13, v14 = Signals.createSignal(nil)
    local v15, u50 = Signals.createSignal(nil)
    local v16, u55 = Signals.createSignal(nil)
    local u56 = 0

    local function requestRemoveAllFromChat(a1) -- Line: 180; upvalues: u56 (ref), u40 (val); types: a1: table
        if #a1 == 0 then
            return
        end

        u56 = u56 + 1
        u40({action = "Remove", token = u56, resources = a1, replacePaths = {}})
    end

    return {
        getIsOpen = u3,
        getIsChatOpen = GetPlayButtonStore(false).getIsActive,
        useIsOpen = function() -- Line: 146; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        setIsOpen = v1,
        getFocusRequest = v12,
        requestFocus = function(a1, a2, a3)
            -- Line: 150
            -- upvalues: u56 (ref), u35 (val), u3 (val)
            -- types: a1: vector, a2: number, a3: userdata?
            u56 = u56 + 1
            u35({
                token = u56,
                position = a1,
                radius = a2,
                model = a3,
                isInWorld = if not u3(false) then true else nil,
            })
        end,
        clearFocus = function() -- Line: 209; upvalues: u35 (val)
            u35(nil)
        end,
        getWorldViewportRect = v2,
        setWorldViewportRect = v3,
        getWorldChatTop = v4,
        setWorldChatTop = v5,
        getWorldChatLeft = v6,
        setWorldChatLeft = v7,
        getWorldCutoutTransitioning = v8,
        setWorldCutoutTransitioning = v9,
        getWorldCameraSettling = v10,
        setWorldCameraSettling = v11,
        isWorldItem = function(a1) -- Line: 222; upvalues: u30 (ref)
            local v1 = false

            if u30 ~= nil then
                v1 = u30(a1)
            end

            return v1
        end,
        setWorldItemResolver = function(a1) -- Line: 225; upvalues: u30 (ref)
            u30 = a1
        end,
        getChatResourceRequest = u39,
        consumeChatResourceRequest = function(a1) -- Line: 229; upvalues: u39 (val), u40 (val)
            local v1 = u39(false)

            if v1 ~= nil and v1.token == a1 then
                u40(nil)
            end
        end,
        requestAddToChat = function(a1, a2, a3) -- Line: 194; upvalues: u56 (ref), u40 (val); types: a2: string?, a3: boolean?
            local v1 = {a1}
            local v2 = if a2 == nil then {} else {a2}

            if #v1 == 0 then
                return
            end

            u56 = u56 + 1
            u40({
                action = "Add",
                token = u56,
                resources = v1,
                replacePaths = v2,
                focusComposer = a3,
            })
        end,
        requestRemoveFromChat = function(a1) -- Line: 198; upvalues: requestRemoveAllFromChat (val)
            requestRemoveAllFromChat({a1})
        end,
        requestAddAllToChat = function(a1, a2, a3) -- Line: 161; upvalues: u56 (ref), u40 (val); types: a1: table, a2: table, a3: boolean?
            if #a1 == 0 then
                return
            end

            u56 = u56 + 1
            u40({
                action = "Add",
                token = u56,
                resources = a1,
                replacePaths = a2,
                focusComposer = a3,
            })
        end,
        requestRemoveAllFromChat = requestRemoveAllFromChat,
        getChatComposerState = v13,
        setChatComposerState = v14,
        getPromptFailure = v15,
        reportPromptFailure = function(a1) -- Line: 242; upvalues: u56 (ref), u50 (val); types: a1: number?
            u56 = u56 + 1
            u50({token = u56, errorCode = a1})
        end,
        getChipEvent = v16,
        reportChipEvent = function(a1, a2) -- Line: 247; upvalues: u56 (ref), u55 (val); types: a1: string, a2: table
            u56 = u56 + 1
            u55({token = u56, kind = a1, uris = a2})
        end,
    }
end