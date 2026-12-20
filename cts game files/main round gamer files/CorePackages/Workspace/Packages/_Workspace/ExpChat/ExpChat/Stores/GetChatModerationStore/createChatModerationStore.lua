-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetChatModerationStore.createChatModerationStore
-- Decompile time: 3.94 ms

local Chat = game:GetService("Chat")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local GetChatStatusStore = require(script.Parent.Parent.GetChatStatusStore)
local EngineFeature = game:GetEngineFeature("EnableChatModerationModeLoggingRefactor")

return function()
    -- Line: 23
    -- upvalues: createSignal (val), GetChatStatusStore (val), EngineFeature (val), Chat (val)
    -- upvalues: RobloxReplicatedStorage (val), createComputed (val)
    local u2, u3 = createSignal(false)
    local u6, u7 = createSignal(false)
    local u10 = GetChatStatusStore(false)
    local u11 = nil

    local function setIsSettingEnabled(a1)
        -- Line: 30
        -- upvalues: EngineFeature (upval), Chat (upval), u11 (ref)
        -- types: a1: boolean
        if EngineFeature then
            Chat:RequestModerationModeEnabled(a1)
            return
        end

        if u11 then
            u11:FireServer(a1)
        end
    end

    local function initialize() -- Line: 40; upvalues: EngineFeature (upval), Chat (upval), u11 (ref)
        if EngineFeature then
            Chat:RequestModerationModeEnabled(false)
            return
        end

        if u11 then
            u11:FireServer(false)
        end
    end

    local u14 = nil

    if not EngineFeature then
        coroutine.wrap(function()
            -- Line: 58
            -- upvalues: u11 (ref), RobloxReplicatedStorage (upval), u3 (val), u7 (val)
            u11 = RobloxReplicatedStorage:WaitForChild("ModerateChatSettingUpdated", 10)

            if u11 then
                u11.OnClientEvent:Connect(function(a1)
                    -- Line: 61
                    -- upvalues: u3 (upval), u7 (upval)
                    -- types: a1: boolean
                    u3(true)
                    u7(a1)
                end)
            end
        end)()
    else
        u14 = (Chat:GetPropertyChangedSignal("ModerationMode")):Connect(function()
            -- Line: 51
            -- upvalues: u3 (val), Chat (upval), u7 (val)
            u3(Chat.ModerationMode ~= "Unsupported")
            u7(Chat.ModerationMode == "Enabled")
        end)
        u3(Chat.ModerationMode ~= "Unsupported")
        u7(Chat.ModerationMode == "Enabled")
    end

    return {
        getIsSettingVisible = createComputed(function(a1) -- Line: 70; upvalues: u2 (val), u10 (val)
            return u2(a1) and u10.getChatStatus(a1) == "Enabled"
        end),
        getIsSettingEnabled = createComputed(function(a1) -- Line: 73; upvalues: u6 (val), u10 (val)
            return u6(a1) and u10.getChatStatus(a1) == "Enabled"
        end),
        setIsSettingEnabled = setIsSettingEnabled,
        initialize = initialize,
        cleanup = function() -- Line: 82; upvalues: u14 (ref)
            if u14 then
                u14:Disconnect()

                u14 = nil
            end
        end,
    }
end