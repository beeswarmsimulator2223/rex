-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts
-- Decompile time: 4.02 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local Foundation = require(CorePackages.Packages.Foundation)
local AvatarEditorPromptsApp = require(script.Components.AvatarEditorPromptsApp)
local Reducer = require(script.Reducer)
local GetGameName = require(script.Thunks.GetGameName)
local AvatarEditorPromptsPolicy = require(script.AvatarEditorPromptsPolicy)
local RoactGlobalConfig = require(script.RoactGlobalConfig)
local ConnectAvatarEditorServiceEvents = require(script.ConnectAvatarEditorServiceEvents)
local u78 = {}
u78.__index = u78

function u78.new()
    -- Line: 30
    -- upvalues: u78 (val), RoactGlobalConfig (val), Roact (val), Rodux (val), Reducer (val), GetGameName (val)
    -- upvalues: RoactRodux (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: Foundation (val), AvatarEditorPromptsPolicy (val), renderWithCoreScriptsStyleProvider (val)
    -- upvalues: AvatarEditorPromptsApp (val), CoreGui (val), ConnectAvatarEditorServiceEvents (val)
    local v1 = setmetatable(
        {},
        u78
    )

    if RoactGlobalConfig.propValidation then
        Roact.setGlobalConfig({propValidation = true})
    end

    if RoactGlobalConfig.elementTracing then
        Roact.setGlobalConfig({elementTracing = true})
    end

    v1.store = Rodux.Store.new(
        Reducer,
        nil,
        {Rodux.thunkMiddleware}
    )
    v1.store:dispatch(GetGameName)

    v1.root = Roact.createElement(
        "Folder",
        {Name = "AvatarEditorPromptsApp"},
        (Roact.createElement(
            RoactRodux.StoreProvider,
            {store = v1.store},
            {
                LocalizationProvider = Roact.createElement(
                    LocalizationProvider,
                    {
                        localization = Localization.new(LocalizationService.RobloxLocaleId),
                    },
                    {
                        FoundationProvider = Roact.createElement(
                            Foundation.FoundationProvider,
                            {colorMode = Foundation.Enums.ColorMode.Dark},
                            {
                                PolicyProvider = Roact.createElement(
                                    AvatarEditorPromptsPolicy.Provider,
                                    {policy = {AvatarEditorPromptsPolicy.Mapper}},
                                    {
                                        ThemeProvider = renderWithCoreScriptsStyleProvider({
                                            AvatarEditorPromptsApp = Roact.createElement(AvatarEditorPromptsApp),
                                        }),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        ))
    )
    v1.element = Roact.mount(v1.root, CoreGui, "AvatarEditorPrompts")
    v1.serviceConnections = ConnectAvatarEditorServiceEvents(v1.store)

    return v1
end

return u78.new()