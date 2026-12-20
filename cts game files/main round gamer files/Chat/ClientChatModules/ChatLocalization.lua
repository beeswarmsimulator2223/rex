-- Script path: game:GetService("Chat").ClientChatModules.ChatLocalization
-- Decompile time: 5.32 ms

local LocalizationService = game:GetService("LocalizationService")
local Chat = game:GetService("Chat")
local success, err = pcall(function() -- Line: 5
    return UserSettings():IsUserFeatureEnabled("UserShouldLocalizeServerMessages")
end)
local u14 = success and err
local u15 = {
    System = "InGame.Chat.Label.SystemMessagePrefix",
    Team = "InGame.Chat.Label.TeamMessagePrefix",
    ["From "] = "InGame.Chat.Label.From",
    ["To "] = "InGame.Chat.Label.To",
}

return {
    _hasFetchedLocalization = false,
    _getTranslator = function(self) -- Line: 18; upvalues: Chat (val), LocalizationService (val)
        if not self._translator and not self._hasFetchedLocalization then
            self._hasFetchedLocalization = true
            local ChatLocalization = Chat:WaitForChild("ChatLocalization", 4)

            if not ChatLocalization then
                warn("Missing ChatLocalization. Chat interface will not be localized.")
            else
                self._translator = ChatLocalization:GetTranslator(LocalizationService.RobloxLocaleId)
                ;(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
                    -- Line: 26
                    -- upvalues: self (val)
                    self._hasFetchedLocalization = false
                    self._translator = nil
                end)
            end
        end

        return self._translator
    end,
    Get = function(a1, a2, a3, a4) -- Line: 38
        local u4 = a3
        pcall(function() -- Line: 40; upvalues: a1 (val), u4 (ref), a2 (val), a4 (val)
            local v1 = a1:_getTranslator()

            if v1 then
                u4 = v1:FormatByKey(a2, a4)
                return
            end

            warn("Missing Translator. Used default for", a2)
        end)

        return u4
    end,
    LocalizeFormattedMessage = function(a1, a2) -- Line: 51; upvalues: u14 (val)
        if not u14 then
            return a2
        end

        local v1, v2 = string.find(a2, "{RBX_LOCALIZATION_KEY}")

        if not v1 then
            return a2
        end

        local v3, v4 = string.find(a2, "{RBX_LOCALIZATION_DEFAULT}")

        if not v3 then
            return a2
        end

        local v5, v6 = string.find(a2, "{RBX_LOCALIZATION_PARAMS}")
        v1 = string.sub(a2, v2 + 1, v3 - 1)

        if not v5 then
            return a1:Get(v1, (string.sub(a2, v4 + 1)))
        end

        local v7 = string.sub(a2, v4 + 1, v5 - 1)
        v5 = string.sub(a2, v6 + 1)
        v6 = {}

        for i, j in string.gmatch(v5, "([^%s]+)=([^%s]+)") do
            v6[i] = j
        end

        return a1:Get(v1, v7, v6)
    end,
    FormatMessageToSend = function(a1, a2, a3, a4, a5) -- Line: 82; upvalues: u14 (val)
        if u14 then
            if a4 and a5 then
                return "{RBX_LOCALIZATION_KEY}"
                    .. a2
                        .. "{RBX_LOCALIZATION_DEFAULT}"
                            .. a3 .. "{RBX_LOCALIZATION_PARAMS}" .. a4 .. "=" .. a5
            end

            return "{RBX_LOCALIZATION_KEY}" .. a2 .. "{RBX_LOCALIZATION_DEFAULT}" .. a3
        end

        if a4 and a5 then
            return string.gsub(a1:Get(a2, a3), "{" .. a4 .. "}", a5)
        end

        return a1:Get(a2, a3)
    end,
    tryLocalize = function(a1, a2) -- Line: 99; upvalues: u15 (val)
        if u15[a2] then
            return a1:Get(u15[a2], a2)
        end

        for k, v in pairs(u15) do
            if string.find(a2, k) then
                return string.gsub(a2, k, a1:Get(v, k), 1)
            end
        end

        return a2
    end,
}