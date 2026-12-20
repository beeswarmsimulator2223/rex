-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety
-- Decompile time: 6.53 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)

require(CorePackages.Packages.UIBlox)

local Dependencies = require(script.Dependencies)
local Localization = Dependencies.Localization
local LocalizationProvider = require(Dependencies.LocalizationProvider)
local playerInterface = require(Dependencies.playerInterface)
local Constants = require(script.Resources.Constants)
local GlobalConfig = require(script.GlobalConfig)
local Reducers = require(script.Reducers)
local TrustAndSafetyApp = require(script.Components.TrustAndSafetyApp)
local TrustAndSafetyAppPolicy = require(script.TrustAndSafetyAppPolicy)

require(script.Actions.OpenReportDialog)
require(script.Actions.OpenReportMenu)

local BeginReportFlow = require(script.Actions.BeginReportFlow)
local SetVoiceReportingFlow = require(script.Actions.SetVoiceReportingFlow)
local SessionUtility = require(script.Utility.SessionUtility)
local FetchPlaceInfo = require(script.Thunks.FetchPlaceInfo)
local u98 = {}

function u98:getInstance() -- Line: 33
    if not self._initialized then
        self:initialize()

        self._initialized = true
    end

    return self
end

function u98:initialize()
    -- Line: 42
    -- upvalues: GlobalConfig (val), Roact (val), FetchPlaceInfo (val), RoactRodux (val), TrustAndSafetyAppPolicy (val)
    -- upvalues: LocalizationProvider (val), TrustAndSafetyApp (val), CoreGui (val)
    if GlobalConfig.propValidation then
        Roact.setGlobalConfig({propValidation = true})
    end

    if GlobalConfig.elementTracing then
        Roact.setGlobalConfig({elementTracing = true})
    end

    self.store = self:createStore()
    self.store:dispatch((FetchPlaceInfo(game.GameId)))

    self.localization = self:createLocalization()
    self.root = Roact.createElement(
        RoactRodux.StoreProvider,
        {store = self.store},
        {
            PolicyProvider = Roact.createElement(
                TrustAndSafetyAppPolicy.Provider,
                {policy = {TrustAndSafetyAppPolicy.Mapper}},
                {
                    LocalizationProvider = Roact.createElement(
                        LocalizationProvider,
                        {localization = self.localization},
                        {TrustAndSafety = Roact.createElement(TrustAndSafetyApp)}
                    ),
                }
            ),
        }
    )
    self.element = Roact.mount(self.root, CoreGui, "TrustAndSafety")
end

function u98.createStore(a1) -- Line: 76; upvalues: Reducers (val), Rodux (val), GlobalConfig (val)
    local v1 = {Rodux.thunkMiddleware}

    if GlobalConfig.logStore then
        table.insert(v1, Rodux.loggerMiddleware)
    end

    return Rodux.Store.new(Reducers, nil, v1)
end

function u98.createLocalization(a1) -- Line: 87; upvalues: LocalizationService (val), Localization (val)
    local u6 = Localization.new(LocalizationService.RobloxLocaleId)
    ;(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
        -- Line: 91
        -- upvalues: LocalizationService (upval), u6 (val)
        u6:SetLocale(LocalizationService.RobloxLocaleId)
    end)

    return u6
end

function u98:openReportDialog(a2, a3) -- Line: 99; upvalues: SetVoiceReportingFlow (val), BeginReportFlow (val)
    self.store:dispatch((SetVoiceReportingFlow(true)))
    self.store:dispatch((BeginReportFlow(a2, a3)))
end

function u98:openReportMenu() -- Line: 104; upvalues: SetVoiceReportingFlow (val), BeginReportFlow (val)
    self.store:dispatch((SetVoiceReportingFlow(true)))
    self.store:dispatch((BeginReportFlow()))
end

return {
    openReportDialogForPlayer = function(a1, a2)
        -- Line: 110
        -- upvalues: playerInterface (val), t (val), SessionUtility (val), u98 (val), Constants (val)
        assert(playerInterface(a1) and t.instanceIsA("Player")(a1))
        SessionUtility.startAbuseReportSession(a2)
        ;(u98:getInstance()):openReportDialog(Constants.ReportType.Player, a1)
    end,
    openReportDialogForPlace = function(a1) -- Line: 115; upvalues: SessionUtility (val), u98 (val), Constants (val)
        SessionUtility.startAbuseReportSession(a1)
        ;(u98:getInstance()):openReportDialog(Constants.ReportType.Place)
    end,
    openReportMenu = function(a1) -- Line: 119; upvalues: SessionUtility (val), u98 (val)
        SessionUtility.startAbuseReportSession(a1)
        u98:getInstance():openReportMenu()
    end,
}