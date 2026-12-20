-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.GameSettingsRowInitializers.ExperienceLanguageSwitcherInitializer
-- Decompile time: 35.88 ms

local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Utility = require(RobloxGui.Modules.Settings.Utility)
local u51 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local EngineFeature = game:GetEngineFeature("UgcLocaleFromGameJoinEnabled")
local u62 = {
    sq = "sq_al",
    ar = "ar_001",
    bn = "bn_bd",
    nb = "nb_no",
    bs = "bs_ba",
    bg = "bg_bg",
    my = "my_mm",
    ["zh-hans"] = "zh_cn",
    ["zh-hant"] = "zh_tw",
    hr = "hr_hr",
    cs = "cs_cz",
    da = "da_dk",
    nl = "nl_nl",
    en = "en_us",
    et = "et_ee",
    fil = "fil_ph",
    fi = "fi_fi",
    fr = "fr_fr",
    ka = "ka_ge",
    de = "de_de",
    el = "el_gr",
    hi = "hi_in",
    hu = "hu_hu",
    id = "id_id",
    it = "it_it",
    ja = "ja_jp",
    kk = "kk_kz",
    km = "km_kh",
    ko = "ko_kr",
    lv = "lv_lv",
    lt = "lt_lt",
    ms = "ms_my",
    pl = "pl_pl",
    pt = "pt_br",
    ro = "ro_ro",
    ru = "ru_ru",
    sr = "sr_rs",
    si = "si_lk",
    sk = "sk_sk",
    sl = "sl_sl",
    es = "es_es",
    sv = "sv_se",
    th = "th_th",
    tr = "tr_tr",
    uk = "uk_ua",
    vi = "vi_vn",
}

return function(a1, a2, a3)
    -- Line: 76
    -- upvalues: Players (val), Url (val), HttpService (val), Utility (val), RobloxTranslator (val), u51 (val)
    -- upvalues: EngineFeature (val), LocalPlayer (val), RunService (val), u62 (val)
    local u3 = 1
    local u4 = 1
    local u5 = false
    local u6 = nil
    local u14 = Players.LocalPlayer.LocaleId:gsub("-", "_")
    local u15 = nil
    local u16 = {}
    local u17 = {}
    local u18 = {}
    local u19 = {}
    local u20 = {}
    local u21 = {}
    local u35 = Url.LOCALE_URL
        .. string.format("v1/locales?displayValueLocale=%s", Players.LocalPlayer.LocaleId:gsub("-", "_"))
    local v1 = HttpService:RequestInternal({Method = "GET", Url = u35})
    local u48 = Url.GAME_INTERNATIONALIZATION_URL
        .. string.format("v1/source-language/games/%d", game.GameId)
    local u53 = HttpService:RequestInternal({Method = "GET", Url = u48})
    local u61 = Url.GAME_INTERNATIONALIZATION_URL
        .. string.format("v1/supported-languages/games/%d/in-experience-language-selection", game.GameId)
    local u66 = HttpService:RequestInternal({Method = "GET", Url = u61})
    local u74 = Url.GAME_INTERNATIONALIZATION_URL
        .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
    local u79 = HttpService:RequestInternal({Method = "GET", Url = u74})

    local function tryGetErrorMessage(a1, a2) -- Line: 135
        local StatusCode = nil

        if a1 and a2 and a2.StatusCode then
            if a2.StatusCode == 401 then
                return "Unauthorized"
            end

            if a2.StatusCode < 200 or 400 <= a2.StatusCode then
                StatusCode = a2.StatusCode
            end

            return StatusCode
        end

        return "Connection error"
    end

    local function createSessionDormantLanguageSwitcherRow()
        -- Line: 148
        -- upvalues: a1 (val), Utility (upval), RobloxTranslator (upval), a2 (val)
        local v1, v2, v3 = Utility:AddNewRow(
            a1,
            RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"),
            "DropDown",
            {RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.Unavailable")},
            1
        )
        a1.LanguageSelectorFrame = v1
        a1.LanguageSelectorLabel = v2
        a1.LanguageSelectorMode = v3

        a1.LanguageSelectorMode:SetInteractable(false)

        a1.LanguageSelectorFrame.LayoutOrder = a2.LanguageSelectorFrame
    end

    local function userExperienceLanguageSettingsCallback(a1_2, a2_2)
        -- Line: 164
        -- upvalues: u51 (upval), createSessionDormantLanguageSwitcherRow (val), u17 (val), u15 (ref), u6 (ref)
        -- upvalues: u21 (val), u18 (val), u16 (val), u3 (ref), u4 (ref), a1 (val), Utility (upval)
        -- upvalues: RobloxTranslator (upval), a2 (val), EngineFeature (upval), LocalPlayer (upval), a3 (val)
        -- upvalues: Url (upval), HttpService (upval), u5 (ref), RunService (upval)
        if not a1_2 then
            if a2_2 == nil then
                a2_2 = "Execution path did not set earliest error to non-nil value."
            end

            u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. a2_2)
            createSessionDormantLanguageSwitcherRow()

            return
        end

        local v1 = false
        local v2 = nil
        local v3 = nil

        for i, j in u17, v2, v3 do
            if j == u15 then
                v1 = true
            end

            if j ~= u6 then
                table.insert(u21, u18[j].localeName)
            end
        end

        table.sort(u21)

        local v4 = true

        if u6 == nil or u18[u6].localeName == nil then
            v4 = false
        end

        if not v4 then
            createSessionDormantLanguageSwitcherRow()
            return
        end

        table.insert(u21, 1, u18[u6].localeName .. " (Original)")

        if v1 == true then
            for k, n in u21 do
                if k ~= 1 and u16[n] == u15 then
                    u3 = k
                    u4 = k
                end
            end
        end

        v2 = a1
        v3 = a1
        local v5 = a1
        local v6, v7, v8 = Utility:AddNewRow(a1, RobloxTranslator:FormatByKey("Feature.SettingsHub.LanguageSelection.SettingLabel"), "DropDown", u21, u3)
        v2.LanguageSelectorFrame = v6
        v3.LanguageSelectorLabel = v7
        v5.LanguageSelectorMode = v8
        a1.LanguageSelectorFrame.LayoutOrder = a2.LanguageSelectorFrame

        if not EngineFeature then
            if u3 ~= 1 then
                v2 = u16[u21[u3]]
                LocalPlayer:SetExperienceSettingsLocaleId(v2)
            else
                LocalPlayer:SetExperienceSettingsLocaleId(u6)
            end
        end

        a1.LanguageSelectorMode.CurrentLocale = a1.LanguageSelectorMode.DropDownFrame.DropDownFrameTextLabel.Text
        a1.LanguageSelectorMode.IndexChanged:connect(function(a1_2)
            -- Line: 252
            -- upvalues: a1 (upval), u18 (upval), u6 (upval), u16 (upval), u21 (upval), a3 (upval), Url (upval)
            -- upvalues: HttpService (upval), u4 (upval), LocalPlayer (upval), u51 (upval), u5 (upval)
            -- upvalues: RunService (upval)
            a1.LanguageSelectorMode:SetInteractable(false)

            local localeId = if a1_2 ~= 1 then
                u18[u16[u21[a1_2]]].localeId
            else
                if u18[u6] == nil then
                    u18[u16[u21[a1_2]]].localeId
                else
                    u18[u6].localeId
            local CurrentLocale = a1.LanguageSelectorMode.CurrentLocale
            local v1 = u21[a1_2]

            if CurrentLocale ~= v1 then
                a1.LanguageSelectorMode.CurrentLocale = v1
                a3("experience_locale", CurrentLocale, v1)
            end

            local u47 = Url.GAME_INTERNATIONALIZATION_URL
                .. string.format("v1/user-localization-settings/universe/%d", game.GameId)
            local v2 = HttpService
            local v3 = {
                Method = "POST",
                Url = u47,
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode({settingValue = {settingType = "SupportedLocale", settingTargetId = localeId}}),
            }
            v2 = v2:RequestInternal(v3)

            local function userExperienceLanguageSettingsUpdateCallback(a1_3, a2)
                -- Line: 301
                -- upvalues: u4 (upval), a1_2 (val), LocalPlayer (upval), u6 (upval), u16 (upval), u21 (upval)
                -- upvalues: u51 (upval), u5 (upval), a1 (upval)
                if not a1_3 then
                    u51:warning("Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. a2)

                    u5 = true
                    local v1 = u4

                    a1.LanguageSelectorMode:SetSelectionIndex(v1)
                else
                    u4 = a1_2

                    if a1_2 ~= 1 then
                        local v2 = u16[u21[a1_2]]
                        LocalPlayer:SetExperienceSettingsLocaleId(v2)
                    else
                        LocalPlayer:SetExperienceSettingsLocaleId(u6)
                    end
                end

                a1.LanguageSelectorMode:SetInteractable(true)
            end

            if RunService:IsStudio() then
                u4 = a1_2

                if a1_2 ~= 1 then
                    v3 = u16[u21[a1_2]]
                    LocalPlayer:SetExperienceSettingsLocaleId(v3)
                else
                    LocalPlayer:SetExperienceSettingsLocaleId(u6)
                end

                a1.LanguageSelectorMode:SetInteractable(true)

                return
            end

            if u5 then
                u5 = false
                u4 = a1_2

                if a1_2 ~= 1 then
                    v3 = u16[u21[a1_2]]
                    LocalPlayer:SetExperienceSettingsLocaleId(v3)
                else
                    LocalPlayer:SetExperienceSettingsLocaleId(u6)
                end

                a1.LanguageSelectorMode:SetInteractable(true)

                return
            end

            if localeId ~= nil then
                v2:Start(function(a1, a2)
                    -- Line: 345
                    -- upvalues: u51 (upval), u47 (val), userExperienceLanguageSettingsUpdateCallback (val)
                    local v1 = false
                    local StatusCode = nil

                    if not a1 or not a2 or not a2.StatusCode then
                        StatusCode = "Connection error"
                    elseif a2.StatusCode == 401 then
                        StatusCode = "Unauthorized"
                    elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                        StatusCode = a2.StatusCode
                    end

                    if StatusCode == nil then
                        u51:info("User Experience Language Settings Update Request: " .. "Succeeded with code - " .. a2.StatusCode)

                        v1 = true
                    else
                        StatusCode = "User Experience Language Settings Update Request: " .. StatusCode
                        u51:warning("GameSettings language selector toggle: Failed to update user experience language status from GameInternationalization API for " .. u47 .. " with error message: " .. StatusCode)
                    end

                    userExperienceLanguageSettingsUpdateCallback(v1, StatusCode)
                end)
                return
            end

            u51:warning("Request to update user experience language status failed, keeping language toggle disabled for the remainder of the session. Error: " .. nil)

            u5 = true
            local v4 = u4

            a1.LanguageSelectorMode:SetSelectionIndex(v4)
            a1.LanguageSelectorMode:SetInteractable(true)
        end)
    end

    local function experienceSourceLanguageCallback(a1, a2)
        -- Line: 374
        -- upvalues: u79 (val), HttpService (upval), u15 (ref), u14 (val), u6 (ref), u20 (val), u19 (val), u51 (upval)
        -- upvalues: u74 (val), userExperienceLanguageSettingsCallback (val)
        -- upvalues: createSessionDormantLanguageSwitcherRow (val)
        if a1 then
            u79:Start(function(a1, a2)
                -- Line: 376
                -- upvalues: HttpService (upval), u15 (upval), u14 (upval), u6 (upval), u20 (upval), u19 (upval)
                -- upvalues: u51 (upval), u74 (upval), userExperienceLanguageSettingsCallback (upval)
                local v1
                local v2 = false
                local StatusCode = nil

                if not a1 or not a2 or not a2.StatusCode then
                    StatusCode = "Connection error"
                elseif a2.StatusCode == 401 then
                    StatusCode = "Unauthorized"
                elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                    StatusCode = a2.StatusCode
                end

                if StatusCode == nil then
                    local success, err = pcall(function()
                        -- Line: 385
                        -- upvalues: HttpService (upval), a2 (val), u15 (upval), u14 (upval), u6 (upval), u20 (upval)
                        -- upvalues: u19 (upval)
                        local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                        if userUniverseLocalizationSettingValue == nil then
                            u15 = u14
                            return
                        end

                        local settingTargetId = userUniverseLocalizationSettingValue.settingTargetId
                        local settingType = userUniverseLocalizationSettingValue.settingType

                        if settingTargetId == nil then
                            u15 = u14
                        end

                        if settingType == "SourceOrTranslation" then
                            if settingTargetId == 1 then
                                u15 = u6
                                return
                            end

                            u15 = u14

                            return
                        end

                        if settingType == "LanguageFamily" then
                            if u20[settingTargetId] == nil then
                                u15 = u14
                                return
                            end

                            u15 = u19[u20[settingTargetId]]

                            return
                        end

                        if settingType == "SupportedLocale" then
                            if u19[settingTargetId] == nil then
                                u15 = u14
                                return
                            end

                            u15 = u19[settingTargetId]
                        end
                    end)
                    v2 = success
                    v1 = err
                else
                    v1 = "User Experience Language Setting Get Request: " .. StatusCode
                end

                if not v2 then
                    u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u74 .. " with error message: " .. v1)
                end

                userExperienceLanguageSettingsCallback(v2, v1)
            end)
            return
        end

        local v1 = a2

        if v1 == nil then
            v1 = "Execution path did not set earliest error to non-nil value."
        end

        u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v1)
        createSessionDormantLanguageSwitcherRow()
    end

    local function experienceSupportedLanguagesCallback(a1, a2)
        -- Line: 451
        -- upvalues: u53 (val), HttpService (upval), u6 (ref), u62 (upval), u51 (upval), u48 (val), u79 (val), u15 (ref)
        -- upvalues: u14 (val), u20 (val), u19 (val), u74 (val), userExperienceLanguageSettingsCallback (val)
        -- upvalues: createSessionDormantLanguageSwitcherRow (val)
        if not a1 then
            local v1 = a2

            if v1 == nil then
                v1 = "Execution path did not set earliest error to non-nil value."
            end

            u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v1)
            createSessionDormantLanguageSwitcherRow()
        else
            u53:Start(function(a1_2, a2_2)
                -- Line: 453
                -- upvalues: HttpService (upval), u6 (upval), u62 (upval), u51 (upval), u48 (upval), a2 (ref), a1 (val)
                -- upvalues: u79 (upval), u15 (upval), u14 (upval), u20 (upval), u19 (upval), u74 (upval)
                -- upvalues: userExperienceLanguageSettingsCallback (upval)
                -- upvalues: createSessionDormantLanguageSwitcherRow (upval)
                local v1
                local v2 = false
                local StatusCode = nil

                if not a1_2 or not a2_2 or not a2_2.StatusCode then
                    StatusCode = "Connection error"
                elseif a2_2.StatusCode == 401 then
                    StatusCode = "Unauthorized"
                elseif a2_2.StatusCode < 200 or 400 <= a2_2.StatusCode then
                    StatusCode = a2_2.StatusCode
                end

                if StatusCode == nil then
                    local success, err = pcall(function()
                        -- Line: 462
                        -- upvalues: HttpService (upval), a2_2 (val), u6 (upval), u62 (upval)
                        local languageCode = (HttpService:JSONDecode(a2_2.Body)).languageCode
                        u6 = u62[languageCode]
                    end)
                    v2 = success
                    v1 = err
                else
                    v1 = "Experience Source Language Request: " .. StatusCode
                end

                if not v2 then
                    u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u48 .. " with error message: " .. v1)
                end

                if a2 == nil then
                    a2 = v1
                end

                if v2 and a1 then
                    u79:Start(function(a1, a2)
                        -- Line: 376
                        -- upvalues: HttpService (upval), u15 (upval), u14 (upval), u6 (upval), u20 (upval), u19 (upval)
                        -- upvalues: u51 (upval), u74 (upval), userExperienceLanguageSettingsCallback (upval)
                        local v1
                        local v2 = false
                        local StatusCode = nil

                        if not a1 or not a2 or not a2.StatusCode then
                            StatusCode = "Connection error"
                        elseif a2.StatusCode == 401 then
                            StatusCode = "Unauthorized"
                        elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                            StatusCode = a2.StatusCode
                        end

                        if StatusCode == nil then
                            local success, err = pcall(function()
                                -- Line: 385
                                -- upvalues: HttpService (upval), a2 (val), u15 (upval), u14 (upval), u6 (upval)
                                -- upvalues: u20 (upval), u19 (upval)
                                local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                                if userUniverseLocalizationSettingValue == nil then
                                    u15 = u14
                                    return
                                end

                                local settingTargetId = userUniverseLocalizationSettingValue.settingTargetId
                                local settingType = userUniverseLocalizationSettingValue.settingType

                                if settingTargetId == nil then
                                    u15 = u14
                                end

                                if settingType == "SourceOrTranslation" then
                                    if settingTargetId == 1 then
                                        u15 = u6
                                        return
                                    end

                                    u15 = u14

                                    return
                                end

                                if settingType == "LanguageFamily" then
                                    if u20[settingTargetId] == nil then
                                        u15 = u14
                                        return
                                    end

                                    u15 = u19[u20[settingTargetId]]

                                    return
                                end

                                if settingType == "SupportedLocale" then
                                    if u19[settingTargetId] == nil then
                                        u15 = u14
                                        return
                                    end

                                    u15 = u19[settingTargetId]
                                end
                            end)
                            v2 = success
                            v1 = err
                        else
                            v1 = "User Experience Language Setting Get Request: " .. StatusCode
                        end

                        if not v2 then
                            u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u74 .. " with error message: " .. v1)
                        end

                        userExperienceLanguageSettingsCallback(v2, v1)
                    end)
                    return
                end

                local v3 = a2

                if v3 == nil then
                    v3 = "Execution path did not set earliest error to non-nil value."
                end

                u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)
                createSessionDormantLanguageSwitcherRow()
            end)
        end
    end

    local function localeInformationCallback(a1, a2)
        -- Line: 493
        -- upvalues: u66 (val), HttpService (upval), u18 (val), u17 (val), u51 (upval), u61 (val), u53 (val), u6 (ref)
        -- upvalues: u62 (upval), u48 (val), u79 (val), u15 (ref), u14 (val), u20 (val), u19 (val), u74 (val)
        -- upvalues: userExperienceLanguageSettingsCallback (val), createSessionDormantLanguageSwitcherRow (val)
        if not a1 then
            local v1 = a2

            if v1 == nil then
                v1 = "Execution path did not set earliest error to non-nil value."
            end

            u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v1)
            createSessionDormantLanguageSwitcherRow()
        else
            u66:Start(function(a1_2, a2_2)
                -- Line: 495
                -- upvalues: HttpService (upval), u18 (upval), u17 (upval), u51 (upval), u61 (upval), a2 (ref), a1 (val)
                -- upvalues: u53 (upval), u6 (upval), u62 (upval), u48 (upval), u79 (upval), u15 (upval), u14 (upval)
                -- upvalues: u20 (upval), u19 (upval), u74 (upval), userExperienceLanguageSettingsCallback (upval)
                -- upvalues: createSessionDormantLanguageSwitcherRow (upval)
                local v1
                local v2 = false
                local StatusCode = nil

                if not a1_2 or not a2_2 or not a2_2.StatusCode then
                    StatusCode = "Connection error"
                elseif a2_2.StatusCode == 401 then
                    StatusCode = "Unauthorized"
                elseif a2_2.StatusCode < 200 or 400 <= a2_2.StatusCode then
                    StatusCode = a2_2.StatusCode
                end

                if StatusCode == nil then
                    local success, err = pcall(function()
                        -- Line: 503
                        -- upvalues: HttpService (upval), a2_2 (val), u18 (upval), u17 (upval)
                        local v1 = {}

                        for k, v in pairs((HttpService:JSONDecode(a2_2.Body)).data) do
                            v1[k] = v.languageCode
                        end

                        local v2 = nil
                        local v3 = nil

                        for i, j in v1, v2, v3 do
                            for k2, n in u18 do
                                if n.languageCode == j then
                                    table.insert(u17, k2)
                                end
                            end
                        end
                    end)
                    v2 = success
                    v1 = err
                else
                    v1 = "Experience Supported Language Language Request: " .. StatusCode
                end

                if not v2 then
                    u51:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u61 .. " with error message: " .. v1)
                end

                if a2 == nil then
                    a2 = v1
                end

                local u46 = v2

                if u46 then
                    u46 = a1
                end

                local u47 = a2

                if not u46 then
                    local v3 = u47

                    if v3 == nil then
                        v3 = "Execution path did not set earliest error to non-nil value."
                    end

                    u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)
                    createSessionDormantLanguageSwitcherRow()
                else
                    u53:Start(function(a1, a2)
                        -- Line: 453
                        -- upvalues: HttpService (upval), u6 (upval), u62 (upval), u51 (upval), u48 (upval), u47 (ref)
                        -- upvalues: u46 (val), u79 (upval), u15 (upval), u14 (upval), u20 (upval), u19 (upval)
                        -- upvalues: u74 (upval), userExperienceLanguageSettingsCallback (upval)
                        -- upvalues: createSessionDormantLanguageSwitcherRow (upval)
                        local v1
                        local v2 = false
                        local StatusCode = nil

                        if not a1 or not a2 or not a2.StatusCode then
                            StatusCode = "Connection error"
                        elseif a2.StatusCode == 401 then
                            StatusCode = "Unauthorized"
                        elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                            StatusCode = a2.StatusCode
                        end

                        if StatusCode == nil then
                            local success, err = pcall(function()
                                -- Line: 462
                                -- upvalues: HttpService (upval), a2 (val), u6 (upval), u62 (upval)
                                local languageCode = (HttpService:JSONDecode(a2.Body)).languageCode
                                u6 = u62[languageCode]
                            end)
                            v2 = success
                            v1 = err
                        else
                            v1 = "Experience Source Language Request: " .. StatusCode
                        end

                        if not v2 then
                            u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u48 .. " with error message: " .. v1)
                        end

                        if u47 == nil then
                            u47 = v1
                        end

                        if v2 and u46 then
                            u79:Start(function(a1, a2)
                                -- Line: 376
                                -- upvalues: HttpService (upval), u15 (upval), u14 (upval), u6 (upval), u20 (upval)
                                -- upvalues: u19 (upval), u51 (upval), u74 (upval)
                                -- upvalues: userExperienceLanguageSettingsCallback (upval)
                                local v1
                                local v2 = false
                                local StatusCode = nil

                                if not a1 or not a2 or not a2.StatusCode then
                                    StatusCode = "Connection error"
                                elseif a2.StatusCode == 401 then
                                    StatusCode = "Unauthorized"
                                elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                                    StatusCode = a2.StatusCode
                                end

                                if StatusCode == nil then
                                    local success, err = pcall(function()
                                        -- Line: 385
                                        -- upvalues: HttpService (upval), a2 (val), u15 (upval), u14 (upval), u6 (upval)
                                        -- upvalues: u20 (upval), u19 (upval)
                                        local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                                        if userUniverseLocalizationSettingValue == nil then
                                            u15 = u14
                                            return
                                        end

                                        local settingTargetId = userUniverseLocalizationSettingValue.settingTargetId
                                        local settingType = userUniverseLocalizationSettingValue.settingType

                                        if settingTargetId == nil then
                                            u15 = u14
                                        end

                                        if settingType == "SourceOrTranslation" then
                                            if settingTargetId == 1 then
                                                u15 = u6
                                                return
                                            end

                                            u15 = u14

                                            return
                                        end

                                        if settingType == "LanguageFamily" then
                                            if u20[settingTargetId] == nil then
                                                u15 = u14
                                                return
                                            end

                                            u15 = u19[u20[settingTargetId]]

                                            return
                                        end

                                        if settingType == "SupportedLocale" then
                                            if u19[settingTargetId] == nil then
                                                u15 = u14
                                                return
                                            end

                                            u15 = u19[settingTargetId]
                                        end
                                    end)
                                    v2 = success
                                    v1 = err
                                else
                                    v1 = "User Experience Language Setting Get Request: " .. StatusCode
                                end

                                if not v2 then
                                    u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u74 .. " with error message: " .. v1)
                                end

                                userExperienceLanguageSettingsCallback(v2, v1)
                            end)
                            return
                        end

                        local v3 = u47

                        if v3 == nil then
                            v3 = "Execution path did not set earliest error to non-nil value."
                        end

                        u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)
                        createSessionDormantLanguageSwitcherRow()
                    end)
                end
            end)
        end
    end

    v1:Start(function(a1, a2)
        -- Line: 542
        -- upvalues: HttpService (upval), u62 (upval), u20 (val), u18 (val), u19 (val), u16 (val), u51 (upval)
        -- upvalues: u35 (val), u66 (val), u17 (val), u61 (val), u53 (val), u6 (ref), u48 (val), u79 (val), u15 (ref)
        -- upvalues: u14 (val), u74 (val), userExperienceLanguageSettingsCallback (val)
        -- upvalues: createSessionDormantLanguageSwitcherRow (val)
        local v1
        local u25 = false
        local StatusCode = nil

        if not a1 or not a2 or not a2.StatusCode then
            StatusCode = "Connection error"
        elseif a2.StatusCode == 401 then
            StatusCode = "Unauthorized"
        elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
            StatusCode = a2.StatusCode
        end

        if StatusCode == nil then
            local success, err = pcall(function()
                -- Line: 551
                -- upvalues: HttpService (upval), a2 (val), u62 (upval), u20 (upval), u18 (upval), u19 (upval)
                -- upvalues: u16 (upval)
                local id, id_2, languageCode, locale, name, name_2

                for k, v in pairs((HttpService:JSONDecode(a2.Body)).data) do
                    languageCode = v.locale.language.languageCode
                    id = v.locale.language.id
                    name = v.locale.language.name
                    locale = v.locale.locale
                    id_2 = v.locale.id
                    name_2 = v.locale.name

                    if u62[languageCode] == locale then
                        u20[id] = id_2
                    end

                    u18[locale] = {
                        localeName = name_2,
                        localeId = id_2,
                        languageName = name,
                        languageId = id,
                        languageCode = languageCode,
                    }
                    u19[id_2] = locale
                    u16[name_2] = locale
                end
            end)
            u25 = success
            v1 = err
        else
            v1 = "Locale Information Request: " .. StatusCode
        end

        if not u25 then
            u51:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u35 .. " with error message: " .. v1)
        end

        local u42 = v1

        if not u25 then
            local v2 = u42

            if v2 == nil then
                v2 = "Execution path did not set earliest error to non-nil value."
            end

            u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v2)
            createSessionDormantLanguageSwitcherRow()
        else
            u66:Start(function(a1, a2)
                -- Line: 495
                -- upvalues: HttpService (upval), u18 (upval), u17 (upval), u51 (upval), u61 (upval), u42 (ref)
                -- upvalues: u25 (val), u53 (upval), u6 (upval), u62 (upval), u48 (upval), u79 (upval), u15 (upval)
                -- upvalues: u14 (upval), u20 (upval), u19 (upval), u74 (upval)
                -- upvalues: userExperienceLanguageSettingsCallback (upval)
                -- upvalues: createSessionDormantLanguageSwitcherRow (upval)
                local v1
                local v2 = false
                local StatusCode = nil

                if not a1 or not a2 or not a2.StatusCode then
                    StatusCode = "Connection error"
                elseif a2.StatusCode == 401 then
                    StatusCode = "Unauthorized"
                elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                    StatusCode = a2.StatusCode
                end

                if StatusCode == nil then
                    local success, err = pcall(function()
                        -- Line: 503
                        -- upvalues: HttpService (upval), a2 (val), u18 (upval), u17 (upval)
                        local v1 = {}

                        for k, v in pairs((HttpService:JSONDecode(a2.Body)).data) do
                            v1[k] = v.languageCode
                        end

                        local v2 = nil
                        local v3 = nil

                        for i, j in v1, v2, v3 do
                            for k2, n in u18 do
                                if n.languageCode == j then
                                    table.insert(u17, k2)
                                end
                            end
                        end
                    end)
                    v2 = success
                    v1 = err
                else
                    v1 = "Experience Supported Language Language Request: " .. StatusCode
                end

                if not v2 then
                    u51:warning("GameSettings language selector initialization: Failed to get response from Localization API for " .. u61 .. " with error message: " .. v1)
                end

                if u42 == nil then
                    u42 = v1
                end

                local u46 = v2

                if u46 then
                    u46 = u25
                end

                local u47 = u42

                if not u46 then
                    local v3 = u47

                    if v3 == nil then
                        v3 = "Execution path did not set earliest error to non-nil value."
                    end

                    u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)
                    createSessionDormantLanguageSwitcherRow()
                else
                    u53:Start(function(a1, a2)
                        -- Line: 453
                        -- upvalues: HttpService (upval), u6 (upval), u62 (upval), u51 (upval), u48 (upval), u47 (ref)
                        -- upvalues: u46 (val), u79 (upval), u15 (upval), u14 (upval), u20 (upval), u19 (upval)
                        -- upvalues: u74 (upval), userExperienceLanguageSettingsCallback (upval)
                        -- upvalues: createSessionDormantLanguageSwitcherRow (upval)
                        local v1
                        local v2 = false
                        local StatusCode = nil

                        if not a1 or not a2 or not a2.StatusCode then
                            StatusCode = "Connection error"
                        elseif a2.StatusCode == 401 then
                            StatusCode = "Unauthorized"
                        elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                            StatusCode = a2.StatusCode
                        end

                        if StatusCode == nil then
                            local success, err = pcall(function()
                                -- Line: 462
                                -- upvalues: HttpService (upval), a2 (val), u6 (upval), u62 (upval)
                                local languageCode = (HttpService:JSONDecode(a2.Body)).languageCode
                                u6 = u62[languageCode]
                            end)
                            v2 = success
                            v1 = err
                        else
                            v1 = "Experience Source Language Request: " .. StatusCode
                        end

                        if not v2 then
                            u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u48 .. " with error message: " .. v1)
                        end

                        if u47 == nil then
                            u47 = v1
                        end

                        if v2 and u46 then
                            u79:Start(function(a1, a2)
                                -- Line: 376
                                -- upvalues: HttpService (upval), u15 (upval), u14 (upval), u6 (upval), u20 (upval)
                                -- upvalues: u19 (upval), u51 (upval), u74 (upval)
                                -- upvalues: userExperienceLanguageSettingsCallback (upval)
                                local v1
                                local v2 = false
                                local StatusCode = nil

                                if not a1 or not a2 or not a2.StatusCode then
                                    StatusCode = "Connection error"
                                elseif a2.StatusCode == 401 then
                                    StatusCode = "Unauthorized"
                                elseif a2.StatusCode < 200 or 400 <= a2.StatusCode then
                                    StatusCode = a2.StatusCode
                                end

                                if StatusCode == nil then
                                    local success, err = pcall(function()
                                        -- Line: 385
                                        -- upvalues: HttpService (upval), a2 (val), u15 (upval), u14 (upval), u6 (upval)
                                        -- upvalues: u20 (upval), u19 (upval)
                                        local userUniverseLocalizationSettingValue = HttpService:JSONDecode(a2.Body).userUniverseLocalizationSettingValue

                                        if userUniverseLocalizationSettingValue == nil then
                                            u15 = u14
                                            return
                                        end

                                        local settingTargetId = userUniverseLocalizationSettingValue.settingTargetId
                                        local settingType = userUniverseLocalizationSettingValue.settingType

                                        if settingTargetId == nil then
                                            u15 = u14
                                        end

                                        if settingType == "SourceOrTranslation" then
                                            if settingTargetId == 1 then
                                                u15 = u6
                                                return
                                            end

                                            u15 = u14

                                            return
                                        end

                                        if settingType == "LanguageFamily" then
                                            if u20[settingTargetId] == nil then
                                                u15 = u14
                                                return
                                            end

                                            u15 = u19[u20[settingTargetId]]

                                            return
                                        end

                                        if settingType == "SupportedLocale" then
                                            if u19[settingTargetId] == nil then
                                                u15 = u14
                                                return
                                            end

                                            u15 = u19[settingTargetId]
                                        end
                                    end)
                                    v2 = success
                                    v1 = err
                                else
                                    v1 = "User Experience Language Setting Get Request: " .. StatusCode
                                end

                                if not v2 then
                                    u51:warning("GameSettings language selector initialization: Failed to get response from GameInternationalization API for " .. u74 .. " with error message: " .. v1)
                                end

                                userExperienceLanguageSettingsCallback(v2, v1)
                            end)
                            return
                        end

                        local v3 = u47

                        if v3 == nil then
                            v3 = "Execution path did not set earliest error to non-nil value."
                        end

                        u51:warning("GameSettings language selector initialization failed to get all required information; defaulting to player locale and disabling language selection toggle. Earliest error message: " .. v3)
                        createSessionDormantLanguageSwitcherRow()
                    end)
                end
            end)
        end
    end)
end