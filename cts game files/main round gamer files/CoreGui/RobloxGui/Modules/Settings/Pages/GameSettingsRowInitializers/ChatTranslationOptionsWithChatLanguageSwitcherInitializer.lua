-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ChatTranslationOptionsWithChatLanguageSwitcherInitializer
-- Decompile time: 15.19 ms

local ChatTranslationOptionsServices = require(script.Parent.ChatTranslationOptionsServices)
local TextChatService = ChatTranslationOptionsServices.TextChatService
local HttpService = ChatTranslationOptionsServices.HttpService
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local GameSettings = ChatTranslationOptionsServices.GameSettings
local Players = ChatTranslationOptionsServices.Players
local LocalPlayer = Players.LocalPlayer
local Utility = require(RobloxGui.Modules.Settings.Utility)
local u45 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u56 = game:DefineFastFlag("FixChatLanguageSwitcherLabel", false)
local GetFStringChatTranslationEnabledLocales = require(RobloxGui.Modules.Flags.GetFStringChatTranslationEnabledLocales)
local EngineFeature = game:GetEngineFeature("TextChatServiceSettingsSaved")
local FFlagChatTranslationReadsUserGameSettings = require(CorePackages.Workspace.Packages.SharedFlags).FFlagChatTranslationReadsUserGameSettings
local u76 = RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: Url (val), Players (val), HttpService (val), u45 (val), u56 (val), Utility (val)
    -- upvalues: RobloxTranslator (val), u76 (val), GameSettings (val), LocalPlayer (val), TextChatService (val)
    -- upvalues: FFlagChatTranslationReadsUserGameSettings (val), EngineFeature (val)
    -- upvalues: GetFStringChatTranslationEnabledLocales (val)
    local u3 = {"en_us"}
    local u5 = {en_us = 1}
    local u7 = {"English"}
    local u22 = Url.LOCALE_URL
        .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
    local v1 = HttpService:RequestInternal({Method = "GET", Url = u22})

    local function localeCodeToLanguageCodeMappingCallback(a1_2, a2_2)
        -- Line: 55
        -- upvalues: u45 (upval), u56 (upval), a1 (val), Utility (upval), RobloxTranslator (upval), u76 (upval)
        -- upvalues: a2 (val), GameSettings (upval), u3 (val), LocalPlayer (upval), TextChatService (upval), u7 (val)
        -- upvalues: a3 (val), FFlagChatTranslationReadsUserGameSettings (upval), EngineFeature (upval)
        local v1, v2, v3, v4, v5, v6, v7, v8, v9

        if not a1_2 then
            local v10, v11

            if a2_2 == nil then
                a2_2 = "Locales call did not set error message to non-nil value"
            end

            u45:warning("GameSettings chat language selector initialization failed to get all required information; defaulting to unavailable for the remainder of this session. Error message: " .. a2_2)

            if not u56 then
                v4 = a1
                v10 = a1
                v11 = a1
                v5, v6, v7 = Utility:AddNewRow(
                    a1,
                    "Chat Language",
                    "DropDown",
                    {u76},
                    1
                )
            else
                v4 = a1
                v10 = a1
                v11 = a1
                v5, v6, v7 = Utility:AddNewRow(
                    a1,
                    RobloxTranslator:FormatByKey("Feature.SettingsHub.Chat.ChatLanguageSelectionLabel"),
                    "DropDown",
                    {u76},
                    1
                )
            end

            v4.ChatLanguageSelectorFrame = v5
            v10.ChatLanguageSelectorLabel = v6
            v11.ChatLanguageSelectorMode = v7
            a1.ChatLanguageSelectorFrame.LayoutOrder = a2.ChatLanguageSelectorFrame
        end

        v4 = nil
        local ChatTranslationLocale = GameSettings.ChatTranslationLocale

        if ChatTranslationLocale ~= "" then
            for i, j in u3 do
                if j == ChatTranslationLocale then
                    v4 = i
                end
            end
        end

        if ChatTranslationLocale == "" then
            for k, n in u3 do
                if n == LocalPlayer.LocaleId:gsub("-", "_") then
                    v4 = k
                    TextChatService.ChatTranslationEnabled = true
                end
            end
        elseif v4 == nil then
            for m, i5 in u3 do
                if i5 == LocalPlayer.LocaleId:gsub("-", "_") then
                    v4 = m
                    TextChatService.ChatTranslationEnabled = true
                end
            end
        end

        if v4 ~= nil then
            GameSettings.ChatTranslationLocale = u3[v4]
        else
            TextChatService.ChatTranslationEnabled = false
            v4 = 1
        end

        LocalPlayer:SetChatTranslationSettingsLocaleId(u3[v4])

        local u94 = u3[v4]

        if not u56 then
            v5 = a1
            v6 = a1
            v7 = a1
            v8, v9, v1 = Utility:AddNewRow(a1, "Chat Language", "DropDown", u7, v4)
        else
            v5 = a1
            v6 = a1
            v7 = a1
            v8, v9, v1 = Utility:AddNewRow(a1, "Chat Translation Language", "DropDown", u7, v4)
        end

        v5.ChatLanguageSelectorFrame = v8
        v6.ChatLanguageSelectorLabel = v9
        v7.ChatLanguageSelectorMode = v1
        a1.ChatLanguageSelectorFrame.LayoutOrder = a2.ChatLanguageSelectorFrame

        a1.ChatLanguageSelectorMode.IndexChanged:connect(function(a1)
            -- Line: 136
            -- upvalues: GameSettings (upval), u3 (upval), LocalPlayer (upval), u94 (ref), a3 (upval)
            local ChatTranslationLocale = GameSettings.ChatTranslationLocale
            local v1 = u3[a1]
            GameSettings.ChatTranslationLocale = v1

            LocalPlayer:SetChatTranslationSettingsLocaleId(v1)

            u94 = v1
            a3("chat_translation_locale", ChatTranslationLocale, v1)
        end)

        local ChatTranslationToggleEnabled = if not FFlagChatTranslationReadsUserGameSettings then
            TextChatService.ChatTranslationToggleEnabled
        else
            GameSettings.ChatTranslationToggleEnabled
        v8 = a1
        v9 = a1
        v1 = a1
        local v12, v13, v14 = Utility:AddNewRow(
            a1,
            RobloxTranslator:FormatByKey("Feature.SettingsHub.Chat.TranslationToggleSetting"),
            "Selector",
            {"On", "Off"},
            if not ChatTranslationToggleEnabled then 2 else 1
        )
        v8.ChatTranslationToggleFrame = v12
        v9.ChatTranslationToggleLabel = v13
        v1.ChatTranslationToggleEnabler = v14
        a1.ChatTranslationToggleFrame.LayoutOrder = a2.ChatTranslationToggleFrame

        a1.ChatTranslationToggleEnabler.IndexChanged:connect(function(a1)
            -- Line: 166
            -- upvalues: FFlagChatTranslationReadsUserGameSettings (upval), GameSettings (upval)
            -- upvalues: TextChatService (upval), EngineFeature (upval), a3 (upval), u94 (ref)
            local v1 = not (a1 ~= 1)
            local ChatTranslationToggleEnabled = if not FFlagChatTranslationReadsUserGameSettings then
                TextChatService.ChatTranslationToggleEnabled
            else
                GameSettings.ChatTranslationToggleEnabled

            if v1 ~= ChatTranslationToggleEnabled then
                if not EngineFeature then
                    TextChatService.ChatTranslationToggleEnabled = v1
                else
                    GameSettings.ChatTranslationToggleEnabled = v1
                end

                a3(
                    "chat_translation_toggle",
                    ChatTranslationToggleEnabled,
                    v1,
                    {locale_id = u94}
                )
            end
        end)

        local ChatTranslationEnabled = if not FFlagChatTranslationReadsUserGameSettings then
            TextChatService.ChatTranslationEnabled
        else
            GameSettings.ChatTranslationEnabled

        if (if not ChatTranslationEnabled then 2 else 1) == 2 then
            a1.ChatLanguageSelectorFrame.Visible = false
            a1.ChatTranslationToggleFrame.Visible = false
        end

        v1 = a1
        v12 = a1
        v13 = a1
        v14, v2, v3 = Utility:AddNewRow(
            a1,
            RobloxTranslator:FormatByKey("Feature.SettingsHub.Chat.TranslationSetting"),
            "Selector",
            {"On", "Off"},
            v9
        )
        v1.ChatTranslationFrame = v14
        v12.ChatTranslationLabel = v2
        v13.ChatTranslationEnabler = v3
        a1.ChatTranslationFrame.LayoutOrder = a2.ChatTranslationFrame

        a1.ChatTranslationEnabler.IndexChanged:connect(function(a1_2)
            -- Line: 208
            -- upvalues: FFlagChatTranslationReadsUserGameSettings (upval), GameSettings (upval)
            -- upvalues: TextChatService (upval), EngineFeature (upval), a3 (upval), LocalPlayer (upval), a1 (upval)
            local v1 = not (a1_2 ~= 1)
            local ChatTranslationEnabled = if not FFlagChatTranslationReadsUserGameSettings then
                TextChatService.ChatTranslationEnabled
            else
                GameSettings.ChatTranslationEnabled

            if not EngineFeature then
                TextChatService.ChatTranslationEnabled = v1
            else
                GameSettings.ChatTranslationEnabled = v1
            end

            a3(
                "chat_translation",
                ChatTranslationEnabled,
                v1,
                {locale_id = LocalPlayer.LocaleId}
            )

            if a1_2 == 1 then
                a1.ChatLanguageSelectorFrame.Visible = true
                a1.ChatTranslationToggleFrame.Visible = true

                return
            end

            a1.ChatLanguageSelectorFrame.Visible = false
            a1.ChatTranslationToggleFrame.Visible = false
        end)
    end

    v1:Start(function(a1, a2)
        -- Line: 235
        -- upvalues: HttpService (upval), GetFStringChatTranslationEnabledLocales (upval), u7 (val), u3 (val), u5 (val)
        -- upvalues: u45 (upval), u22 (val), localeCodeToLanguageCodeMappingCallback (val)
        local v1
        local v2 = false

        if not a1 then
            v1 = "Locale Code to Language Code Mapping Request: Connection error"
        elseif a2.StatusCode == 401 then
            v1 = "Locale Code to Language Code Mapping Request: Unauthorized"
        elseif a2.StatusCode < 200 then
            v1 = "Locale Code to Language Code Mapping Request Status code: " .. a2.StatusCode
        elseif not (400 <= a2.StatusCode) then
            local success, err = pcall(function()
                -- Line: 246
                -- upvalues: HttpService (upval), a2 (val), GetFStringChatTranslationEnabledLocales (upval), u7 (upval)
                -- upvalues: u3 (upval), u5 (upval)
                local locale, name
                local v1 = HttpService:JSONDecode(a2.Body)
                local v2 = GetFStringChatTranslationEnabledLocales():gmatch("([^,]+)")
                local u73 = {}

                for i in v2 do
                    table.insert(u73, i)
                end

                local function shouldAddLocaleAsChatTranslationOption(a1) -- Line: 256; upvalues: u73 (val)
                    for i, j in u73 do
                        if j == a1 then
                            return true
                        end
                    end

                    return false
                end

                local v3 = 2

                for k, v in pairs(v1.data) do
                    locale = v.locale.locale
                    name = v.locale.language.name

                    if locale ~= "en_us" then
                        for j, k2 in u73 do
                            if k2 == locale then
                                if true then
                                    table.insert(u7, name)

                                    u3[v3] = locale
                                    u5[locale] = v3
                                    v3 = v3 + 1
                                end

                                break
                            end
                        end

                        if false then
                            table.insert(u7, name)

                            u3[v3] = locale
                            u5[locale] = v3
                            v3 = v3 + 1
                        end
                    else
                        u7[1] = name
                    end
                end
            end)
            v2 = success
            v1 = err
        else
            v1 = "Locale Code to Language Code Mapping Request Status code: " .. a2.StatusCode
        end

        if not v2 then
            u45:warning("GameSettings chat language selector initialization: Failed to get response from Localization API for " .. u22 .. " with error message: " .. v1)
        end

        localeCodeToLanguageCodeMappingCallback(v2, v1)
    end)
end