-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Utility.MockFTUXStyleAndLocalizationComponent
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local LocalizationService = game:GetService("LocalizationService")
local renderWithCoreScriptsStyleProvider = require(script.Parent.Parent.Parent.Common.renderWithCoreScriptsStyleProvider)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = (require(CorePackages.Workspace.Packages.Localization)).LocalizationProvider

return function(a1)
    -- Line: 10
    -- upvalues: Roact (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: renderWithCoreScriptsStyleProvider (val)
    return Roact.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FTUXMock = Roact.createElement(
                "ScreenGui",
                {},
                {
                    ThemeProvider = renderWithCoreScriptsStyleProvider({
                        Frame = Roact.createElement(
                            "Frame",
                            {Size = UDim2.new(1, 0, 1, 0)},
                            a1
                        ),
                    }),
                }
            ),
        }
    )
end