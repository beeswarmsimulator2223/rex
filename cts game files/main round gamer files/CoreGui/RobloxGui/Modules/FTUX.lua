-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX
-- Decompile time: 2.03 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Roact = require(CorePackages.Packages.Roact)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local FTUXPanel = require(script.Components.FTUXPanel)
local GetFeatures = require(script.Features.GetFeatures)

require(script.Enums.PlatformEnum)

return {
    mountFtuxMenu = function(a1)
        -- Line: 22
        -- upvalues: Roact (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
        -- upvalues: renderWithCoreScriptsStyleProvider (val), FTUXPanel (val), GetFeatures (val), CoreGui (val)
        (game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        ;(game:GetService("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)

        local v1 = Roact.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {
                FTUXMenu = Roact.createElement(
                    "ScreenGui",
                    {},
                    {
                        ThemeProvider = renderWithCoreScriptsStyleProvider({
                            FtuxPanel = Roact.createElement(
                                FTUXPanel,
                                {platform = a1},
                                {}
                            ),
                        }),
                    }
                ),
            }
        )
        GetFeatures(a1)
        Roact.mount(v1, CoreGui, "FTUXMenu")
    end,
}