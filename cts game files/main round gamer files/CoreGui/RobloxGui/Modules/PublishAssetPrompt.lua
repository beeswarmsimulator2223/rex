-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt
-- Decompile time: 3.25 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local renderWithCoreScriptsStyleProvider = require(script.Parent.Common.renderWithCoreScriptsStyleProvider)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local PublishAssetPromptApp = require(script.Components.PublishAssetPromptApp)
local Reducer = require(script.Reducer)
local ConnectAssetServiceEvents = require(script.ConnectAssetServiceEvents)
local FFlagUseSignalsForPublishAssetPrompt = require(script.Flags.FFlagUseSignalsForPublishAssetPrompt)
local GetIECPublishPromptStore = if not FFlagUseSignalsForPublishAssetPrompt then
    nil
else
    require(script.Stores.GetIECPublishPromptStore)
local u69 = {}
u69.__index = u69

function u69.new()
    -- Line: 28
    -- upvalues: u69 (val), Roact (val), PublishAssetPromptApp (val), FFlagUseSignalsForPublishAssetPrompt (val)
    -- upvalues: GetIECPublishPromptStore (val), Rodux (val), Reducer (val), renderWithCoreScriptsStyleProvider (val)
    -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val), RoactRodux (val)
    -- upvalues: CoreGui (val), ConnectAssetServiceEvents (val)
    local v1 = setmetatable(
        {},
        u69
    )
    local v2 = Roact.createElement(PublishAssetPromptApp)

    if not FFlagUseSignalsForPublishAssetPrompt then
        v1.store = Rodux.Store.new(
            Reducer,
            nil,
            {Rodux.thunkMiddleware}
        )
    else
        v1.store = GetIECPublishPromptStore(false)
    end

    local v3 = renderWithCoreScriptsStyleProvider({
        LocalizationProvider = Roact.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {PublishAssetPromptApp = v2}
        ),
    })
    v1.root = Roact.createElement(
        "Folder",
        {Name = "PublishAssetPrompt"},
        if not FFlagUseSignalsForPublishAssetPrompt then
            Roact.createElement(
                RoactRodux.StoreProvider,
                {store = v1.store},
                {ThemeProvider = v3}
            )
        else
            v3
    )
    v1.element = Roact.mount(v1.root, CoreGui, "PublishAssetPrompt")
    v1.serviceConnections = ConnectAssetServiceEvents(v1.store)

    return v1
end

return u69.new()