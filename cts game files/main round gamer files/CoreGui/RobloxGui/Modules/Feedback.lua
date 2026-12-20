-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback
-- Decompile time: 2.50 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local GlobalConfig = require(script.GlobalConfig)
local Reducers = require(script.Reducers)
local FeedbackApp = require(script.Components.FeedbackApp)

return {
    initialize = function()
        -- Line: 23
        -- upvalues: GlobalConfig (val), Roact (val), Rodux (val), Reducers (val), RoactRodux (val)
        -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val), FeedbackApp (val)
        -- upvalues: CoreGui (val)
        if GlobalConfig.propValidation then
            Roact.setGlobalConfig({propValidation = true})
        end

        if GlobalConfig.elementTracing then
            Roact.setGlobalConfig({elementTracing = true})
        end

        local v1 = {Rodux.thunkMiddleware}

        if GlobalConfig.logStore then
            table.insert(v1, Rodux.loggerMiddleware)
        end

        Roact.mount(
            Roact.createElement(
                RoactRodux.StoreProvider,
                {store = Rodux.Store.new(Reducers, nil, v1)},
                {
                    LocalizationProvider = Roact.createElement(
                        LocalizationProvider,
                        {
                            localization = Localization.new(LocalizationService.RobloxLocaleId),
                        },
                        {Feedback = Roact.createElement(FeedbackApp)}
                    ),
                }
            ),
            CoreGui,
            "Feedback"
        )
    end,
}