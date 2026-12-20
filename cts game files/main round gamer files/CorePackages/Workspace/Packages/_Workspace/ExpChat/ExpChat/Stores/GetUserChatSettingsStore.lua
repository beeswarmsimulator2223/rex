-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetUserChatSettingsStore
-- Decompile time: 5.00 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Signals = require(Parent.Signals)
local SharedFlags = require(Parent.SharedFlags)
local createUserChatSettingStore = require(script.createUserChatSettingStore)
local FFlagAIRephraseSettingEnabled = SharedFlags.FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = SharedFlags.FFlagChatSummariesSettingEnabled

local function applyAIRephraseFeatureValue(a1, a2, a3, a4)
    -- Line: 15
    -- types: a1: string, a2: string, a3: function, a4: function
    if a1 == "AIRephraseSettingStatus" then
        local v1 = true

        if a2 ~= "Enabled" then
            v1 = a2 == "Disabled"
        end

        a3(v1)
        a4(a2 == "Enabled")
    end
end

local function buildAIRephraseConfig() -- Line: 27
    return {
        requiresChatEnabled = true,
        setupListener = function(a1, a2) -- Line: 29; types: a1: function, a2: function
            return function() -- Line: 30
            end
        end,
        buildFeatureValueHandler = function(a1, a2) -- Line: 32
            return function(a1_2, a2_2) -- Line: 33; upvalues: a1 (val), a2 (val); types: a1_2: string, a2_2: string
                if a1_2 == "AIRephraseSettingStatus" then
                    local v1 = true

                    if a2_2 ~= "Enabled" then
                        v1 = a2_2 == "Disabled"
                    end

                    a1(v1)
                    a2(a2_2 == "Enabled")
                end
            end
        end,
        onSetEnabled = function(a1, a2) -- Line: 37; types: a1: boolean, a2: function
            a2(a1)
        end,
    }
end

local function applyChatSummariesFeatureValue(a1, a2, a3, a4)
    -- Line: 44
    -- types: a1: string, a2: string, a3: function, a4: function
    if a1 == "AllowThirdPartySummary" then
        local v1 = true

        if a2 ~= "Enabled" then
            v1 = a2 == "Disabled"
        end

        a3(v1)
        a4(a2 == "Enabled")
    end
end

local function buildChatSummariesConfig() -- Line: 56
    return {
        requiresChatEnabled = false,
        setupListener = function(a1, a2) -- Line: 58; types: a1: function, a2: function
            return function() -- Line: 59
            end
        end,
        buildFeatureValueHandler = function(a1, a2) -- Line: 61
            return function(a1_2, a2_2) -- Line: 62; upvalues: a1 (val), a2 (val); types: a1_2: string, a2_2: string
                if a1_2 == "AllowThirdPartySummary" then
                    local v1 = true

                    if a2_2 ~= "Enabled" then
                        v1 = a2_2 == "Disabled"
                    end

                    a1(v1)
                    a2(a2_2 == "Enabled")
                end
            end
        end,
        onSetEnabled = function(a1, a2) -- Line: 66; types: a1: boolean, a2: function
            a2(a1)
        end,
    }
end

local u25 = if not FFlagAIRephraseSettingEnabled then
    nil
else
    Signals.createComputed(function()
        -- Line: 74
        -- upvalues: createUserChatSettingStore (val), buildAIRephraseConfig (val)
        return createUserChatSettingStore((buildAIRephraseConfig()))
    end)
local u33 = if not FFlagChatSummariesSettingEnabled then
    nil
else
    Signals.createComputed(function()
        -- Line: 80
        -- upvalues: createUserChatSettingStore (val), buildChatSummariesConfig (val)
        return createUserChatSettingStore((buildChatSummariesConfig()))
    end)

return {
    getAIRephraseSettingStore = u25,
    getChatSummariesSettingStore = u33,
    updateExpChatFeatureValue = function(a1, a2) -- Line: 88; upvalues: u25 (val), u33 (val); types: a1: string, a2: string
        if u25 then
            u25(false).setIsSettingVisible(a1, a2)
        end

        if u33 then
            u33(false).setIsSettingVisible(a1, a2)
        end
    end,
}