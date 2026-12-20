-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetUserChatSettingsStore.createUserChatSettingStore
-- Decompile time: 3.09 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local GetChatStatusStore = require(script.Parent.Parent.GetChatStatusStore)

return function(a1)
    -- Line: 49
    -- upvalues: createSignal (val), GetChatStatusStore (val), createComputed (val)
    -- types: a1: table
    local u3, v1 = createSignal(false)
    local u7, u8 = createSignal(false)
    local requiresChatEnabled = if a1.requiresChatEnabled == nil then false else a1.requiresChatEnabled
    local u14 = GetChatStatusStore(false)
    local v2 = createComputed(function(a1) -- Line: 58; upvalues: requiresChatEnabled (val), u3 (val), u14 (val)
        if requiresChatEnabled then
            return u3(a1) and u14.getChatStatus(a1) == "Enabled"
        end

        return u3(a1)
    end)
    local v3 = createComputed(function(a1) -- Line: 65; upvalues: requiresChatEnabled (val), u7 (val), u14 (val)
        if requiresChatEnabled then
            return u7(a1) and u14.getChatStatus(a1) == "Enabled"
        end

        return u7(a1)
    end)
    local v4 = if not a1.buildFeatureValueHandler then
        function(a1, a2) -- Line: 74; types: a1: string, a2: string
        end
    else
        a1.buildFeatureValueHandler(v1, u8)
    local v5 = a1.setupListener(v1, u8)
    local v6 = {
        getIsSettingVisible = v2,
        getIsSettingEnabled = v3,
        setIsSettingVisible = v4,
        setIsSettingEnabled = function(a1_2) -- Line: 82; upvalues: a1 (val), u8 (val); types: a1_2: boolean
            a1.onSetEnabled(a1_2, u8)
        end,
    }
    local onInitialize = a1.onInitialize
        or function() -- Line: 85
        end
    v6.initialize = onInitialize
    v6.cleanup = v5

    return v6
end