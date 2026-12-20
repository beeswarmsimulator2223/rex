-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Hooks.useLocalizedLabels
-- Decompile time: 5.18 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationRoactContext = Localization.LocalizationRoactContext
local FFlagHelpPageCCL = require(Parent_2.Flags.FFlagHelpPageCCL)

local function useTranslator() -- Line: 15; upvalues: React (val), Players (val), LocalizationService (val)
    local v1, u4 = React.useState(nil)
    React.useEffect(
        function() -- Line: 18; upvalues: Players (upval), LocalizationService (upval), u4 (val)
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer == nil then
                return
            end

            local u2 = false
            task.spawn(function()
                -- Line: 25
                -- upvalues: LocalizationService (upval), LocalPlayer (val), u2 (ref), u4 (upval)
                local success, err = pcall(function()
                    -- Line: 26
                    -- upvalues: LocalizationService (upval), LocalPlayer (upval)
                    return LocalizationService:GetTranslatorForPlayerAsync(LocalPlayer)
                end)

                if success and not u2 then
                    u4(err)
                end
            end)

            return function() -- Line: 34; upvalues: u2 (ref)
                u2 = true
            end
        end,
        {}
    )

    return v1
end

local function getExperienceLocalizedLabel(a1, a2) -- Line: 42; types: a1: userdata, a2: string
    local success, err = pcall(function() -- Line: 43; upvalues: a1 (val), a2 (val)
        return a1:FormatByKey(a2)
    end)

    if success and type(err) == "string" and err ~= "" then
        return err
    end

    local success_2, err_2 = pcall(function() -- Line: 50; upvalues: a1 (val), a2 (val)
        return a1:Translate(game, a2)
    end)

    if success_2 and type(err_2) == "string" and err_2 ~= "" then
        return err_2
    end

    return nil
end

return function(a1, a2)
    -- Line: 60
    -- upvalues: FFlagHelpPageCCL (val), useLocalization (val), React (val), LocalizationRoactContext (val)
    -- upvalues: useTranslator (val), getExperienceLocalizedLabel (val)
    -- types: a1: table, a2: userdata?
    local err, success, v1

    if not FFlagHelpPageCCL then
        return useLocalization(a1)
    end

    local u51 = React.useContext(LocalizationRoactContext)
    local genericAction = useLocalization({genericAction = "InGame.HelpMenu.GenericAction"}).genericAction
    local v2 = useTranslator()
    local v3 = a2 or v2
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        if j ~= "" then
            success, err = pcall(function() -- Line: 78; upvalues: u51 (val), j (val)
                return u51:Format(j)
            end)

            if not success or type(err) ~= "string" then
                if v3 == nil then
                    v4[i] = j
                else
                    v1 = getExperienceLocalizedLabel(v3, j)

                    if v1 == nil then
                        v4[i] = j
                    else
                        v4[i] = v1
                    end
                end
            elseif err ~= "" then
                v4[i] = err
            elseif v3 == nil then
                v4[i] = j
            else
                v1 = getExperienceLocalizedLabel(v3, j)

                if v1 == nil then
                    v4[i] = j
                else
                    v4[i] = v1
                end
            end
        else
            v4[i] = genericAction
        end
    end

    return v4
end