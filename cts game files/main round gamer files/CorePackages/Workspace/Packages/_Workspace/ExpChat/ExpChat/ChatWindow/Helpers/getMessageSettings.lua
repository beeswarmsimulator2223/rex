-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.Helpers.getMessageSettings
-- Decompile time: 5.49 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Config = require(ExpChat.Config)
local memoize = require(ExpChat.memoize)
local FFlagEnableInExpChatRewrite = require(ExpChat.Flags.FFlagEnableInExpChatRewrite)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local formatGlobalChatPrefix = require(ExpChat.formatGlobalChatPrefix)

local function v1(a1) -- Line: 9
    local v1 = true

    if a1 ~= nil then
        v1 = a1 == ""
    end

    return v1
end

return (memoize(function(a1, a2, a3)
    -- Line: 16
    -- upvalues: FFlagExpChatGlobalTabDefault (val), formatGlobalChatPrefix (val), FFlagEnableInExpChatRewrite (val)
    -- upvalues: Config (val)
    local v1 = {text = a1.text or ""}
    v1.prefixText = if not FFlagExpChatGlobalTabDefault then
        a1.prefixText or ""
    else
        formatGlobalChatPrefix(a1.prefixText or "", a1, a3)
    v1.translation = a1.translation or ""
    v1.useTranslation = a1.useTranslation
    v1.bodyTextProperties = {}
    v1.prefixTextProperties = {}
    v1.wasRewritten = if not FFlagEnableInExpChatRewrite then nil else a1.wasRewritten or false
    v1.originalText = if not FFlagEnableInExpChatRewrite then nil else a1.originalText or ""

    if a2 then
        for k, v in pairs(Config.DefaultChatWindowMessagePropertiesInstanceSettings) do
            v1.bodyTextProperties[k] = a2[k]
            v1.prefixTextProperties[k] = a2[k]
        end
    end

    if a1.chatWindowMessageProperties then
        local chatWindowMessageProperties = a1.chatWindowMessageProperties
        local Text = chatWindowMessageProperties.Text
        local v2 = true

        if Text ~= nil then
            v2 = Text == ""
        end

        local text = if not v2 then chatWindowMessageProperties.Text else v1.text
        v1.text = text
        local PrefixText = chatWindowMessageProperties.PrefixText
        v2 = true

        if PrefixText ~= nil then
            v2 = PrefixText == ""
        end

        local prefixText = if not v2 then chatWindowMessageProperties.PrefixText else v1.prefixText
        v1.prefixText = prefixText
        local Translation = chatWindowMessageProperties.Translation
        v2 = true

        if Translation ~= nil then
            v2 = Translation == ""
        end

        local translation = if not v2 then
            chatWindowMessageProperties.Translation
        else
            v1.translation
        v1.translation = translation

        for k2, i in pairs(Config.DefaultChatWindowMessagePropertiesInstanceSettings) do
            v1.bodyTextProperties[k2] = chatWindowMessageProperties[k2]
            v1.prefixTextProperties[k2] = chatWindowMessageProperties[k2]
        end

        if chatWindowMessageProperties.PrefixTextProperties then
            local PrefixTextProperties = chatWindowMessageProperties.PrefixTextProperties
            local PrefixText_2 = PrefixTextProperties.PrefixText
            local v3 = true

            if PrefixText_2 ~= nil then
                v3 = PrefixText_2 == ""
            end

            local prefixText_2 = if not v3 then PrefixTextProperties.PrefixText else v1.prefixText
            v1.prefixText = prefixText_2

            for k3, j in pairs(Config.DefaultChatWindowMessagePropertiesInstanceSettings) do
                v1.prefixTextProperties[k3] = PrefixTextProperties[k3]
            end

            local UIGradient = PrefixTextProperties:FindFirstChildOfClass("UIGradient")

            if UIGradient then
                v3 = {}

                for k4, k5 in pairs(Config.DefaultChatWindowChildrenCustomizationProperties.UIGradient) do
                    v3[k4] = UIGradient[k4]
                end

                v1.prefixTextProperties.UIGradient = v3
            end
        end
    end

    return v1
end))