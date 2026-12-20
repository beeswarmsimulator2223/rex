-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.DefaultClientChatModules.ChatLocalization
-- Decompile time: 4.99 ms

local LocalizationService = game:GetService("LocalizationService")
local Chat = game:GetService("Chat")
local u10 = {System = "InGame.Chat.Label.SystemMessagePrefix", Team = "InGame.Chat.Label.TeamMessagePrefix"}
local u13 = {
    ["From(%s.+)"] = {English = "From", LocalizationKey = "InGame.Chat.Label.From"},
    ["To(%s.+)"] = {English = "To", LocalizationKey = "InGame.Chat.Label.To"},
}

return {
    _hasFetchedLocalization = false,
    _getTranslator = function(self) -- Line: 27; upvalues: Chat (val), LocalizationService (val)
        if not self._translator and not self._hasFetchedLocalization then
            self._hasFetchedLocalization = true
            local ChatLocalization = Chat:WaitForChild("ChatLocalization", 4)

            if not ChatLocalization then
                warn("Missing ChatLocalization. Chat interface will not be localized.")
            else
                self._translator = ChatLocalization:GetTranslator(LocalizationService.RobloxLocaleId)
                ;(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
                    -- Line: 35
                    -- upvalues: self (val)
                    self._hasFetchedLocalization = false
                    self._translator = nil
                end)
            end
        end

        return self._translator
    end,
    Get = function(a1, a2, a3, a4) -- Line: 47
        local u4 = a3
        pcall(function() -- Line: 49; upvalues: a1 (val), u4 (ref), a2 (val), a4 (val)
            local v1 = a1:_getTranslator()

            if v1 then
                u4 = v1:FormatByKey(a2, a4)
                return
            end

            warn("Missing Translator. Used default for", a2)
        end)

        return u4
    end,
    LocalizeFormattedMessage = function(a1, a2) -- Line: 60
        local v1, v2 = string.find(a2, "{RBX_LOCALIZATION_KEY}")

        if not v1 then
            return a2
        end

        local v3, v4 = string.find(a2, "{RBX_LOCALIZATION_DEFAULT}")

        if not v3 then
            return a2
        end

        local v5, v6 = string.find(a2, "{RBX_LOCALIZATION_PARAMS}")
        local v7 = string.sub(a2, v2 + 1, v3 - 1)

        if not v5 then
            return a1:Get(v7, (string.sub(a2, v4 + 1)))
        end

        local v8 = string.sub(a2, v4 + 1, v5 - 1)
        local v9 = {}

        for i, j in string.gmatch(string.sub(a2, v6 + 1), "([^%s]+)=([^%s]+)") do
            v9[i] = j
        end

        return a1:Get(v7, v8, v9)
    end,
    FormatMessageToSend = function(a1, a2, a3, a4, a5) -- Line: 89
        if a4 and a5 then
            return "{RBX_LOCALIZATION_KEY}"
                .. a2
                    .. "{RBX_LOCALIZATION_DEFAULT}"
                        .. a3 .. "{RBX_LOCALIZATION_PARAMS}" .. a4 .. "=" .. a5
        end

        return "{RBX_LOCALIZATION_KEY}" .. a2 .. "{RBX_LOCALIZATION_DEFAULT}" .. a3
    end,
    tryLocalize = function(a1, a2) -- Line: 100; upvalues: u10 (val), u13 (val)
        local v1, v2, v3

        if u10[a2] then
            return a1:Get(u10[a2], a2)
        end

        for k, v in pairs(u10) do
            if string.find(a2, k) then
                return string.gsub(a2, k, a1:Get(v, k), 1)
            end
        end

        for k2, i in pairs(u13) do
            v1 = string.find(a2, k2)
            v2 = string.match(a2, k2)

            if v1 and v2 then
                v3 = a1:Get(i.LocalizationKey, i.English)
                return (if not (v1 > 1) then "" else a2:sub(1, v1 - 1)) .. v3 .. v2
            end
        end

        return a2
    end,
}