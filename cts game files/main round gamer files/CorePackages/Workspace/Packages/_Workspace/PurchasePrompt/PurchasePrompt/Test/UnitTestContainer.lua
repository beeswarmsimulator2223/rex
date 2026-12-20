-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Test.UnitTestContainer
-- Decompile time: 3.66 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local LocalizationService = game:GetService("LocalizationService")
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local Roact = PurchasePromptDeps.Roact
local Rodux = PurchasePromptDeps.Rodux
local RoactRodux = PurchasePromptDeps.RoactRodux
local LocaleProvider = require(Parent.IAPExperience).Locale.LocaleProvider
local LayoutValuesProvider = require(PurchasePrompt.Components.Connection.LayoutValuesProvider)
local LocalizationContextProvider = require(PurchasePrompt.Components.Connection.LocalizationContextProvider)
local Reducer = require(PurchasePrompt.Reducers.Reducer)
local LayoutValues = require(PurchasePrompt.Services.LayoutValues)
local StyleProviderWithDefaultTheme = (require(Parent.Style)).StyleProviderWithDefaultTheme
local Localization = require(Parent.RobloxAppLocales).Localization
local v1 = Roact.Component:extend("UnitTestContainer")

function v1.init(a1)
    -- Line: 26
    -- upvalues: LayoutValues (val), Rodux (val), Reducer (val), LocalizationService (val), Localization (val)
    a1.layoutValues = LayoutValues.new(false).layout
    local overrideStore = a1.props.overrideStore or Rodux.Store.new(
        Reducer,
        {}
    )
    a1.store = overrideStore
    a1.localizationContext = Localization.new(a1.props.overrideLocale or LocalizationService.RobloxLocaleId)
end

function v1.render(a1)
    -- Line: 34
    -- upvalues: Roact (val), RoactRodux (val), LocaleProvider (val), LocalizationService (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), LocalizationContextProvider (val), LayoutValuesProvider (val)
    local v1 = false

    if a1.props[Roact.Children] ~= nil then
        v1 = #a1.props[Roact.Children] > 0
    end

    assert(v1, "UnitTestContainer: no children provided, nothing will be tested")

    return Roact.createElement(
        RoactRodux.StoreProvider,
        {store = a1.store},
        {
            LocaleProvider = Roact.createElement(
                LocaleProvider,
                {locale = LocalizationService.RobloxLocaleId},
                {
                    StyleProvider = Roact.createElement(
                        StyleProviderWithDefaultTheme,
                        {
                            LocalizationContextProvider = Roact.createElement(
                                LocalizationContextProvider,
                                {
                                    localizationContext = a1.localizationContext,
                                    render = function()
                                        -- Line: 49
                                        -- upvalues: Roact (upval), LayoutValuesProvider (upval), a1 (val)
                                        return Roact.createElement(
                                            LayoutValuesProvider,
                                            {
                                                isTenFootInterface = false,
                                                render = function() -- Line: 52; upvalues: Roact (upval), a1 (upval)
                                                    return Roact.createElement(
                                                        "ScreenGui",
                                                        {AutoLocalize = false, IgnoreGuiInset = true},
                                                        a1.props[Roact.Children]
                                                    )
                                                end,
                                            }
                                        )
                                    end,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return v1