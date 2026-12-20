-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.UniversalShareSheetScreenGui
-- Decompile time: 5.12 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local AppCommonLib = require(Parent.AppCommonLib)
local Foundation = require(Parent.Foundation)
local InExperienceLocales = require(Parent.InExperienceLocales)
local Localization_2 = require(Parent.Localization)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SignalsReact = require(Parent.SignalsReact)
local FFlagShareSheetFoundationDevice = require(script.Parent.Flags.FFlagShareSheetFoundationDevice)
local UniversalShareSheetHost = require(script.Parent.Components.UniversalShareSheet.UniversalShareSheetHost)
local GetLocalizationServiceStore = Localization_2.GetLocalizationServiceStore
local Localization = InExperienceLocales.Localization
local LocalizationProvider = Localization_2.LocalizationProvider

local function UniversalShareSheetScreenGui()
    -- Line: 24
    -- upvalues: React (val), GetLocalizationServiceStore (val), SignalsReact (val), Localization (val)
    -- upvalues: Foundation (val), FFlagShareSheetFoundationDevice (val), AppCommonLib (val), LocalizationProvider (val)
    -- upvalues: UniversalShareSheetHost (val)
    local v1, v2 = React.useState(nil)
    local u10 = SignalsReact.useSignalState((GetLocalizationServiceStore()).getRobloxLocaleId)

    return React.createElement(
        "ScreenGui",
        {
            DisplayOrder = 15,
            IgnoreGuiInset = true,
            Name = "UniversalShareSheetScreenGui",
            ResetOnSpawn = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            ref = v2,
        },
        {
            FoundationProvider = React.createElement(
                Foundation.FoundationProvider,
                {
                    colorMode = Foundation.Enums.ColorMode.Dark,
                    device = if not FFlagShareSheetFoundationDevice then nil else AppCommonLib.getDeviceType(),
                },
                {
                    LocalizationProvider = React.createElement(
                        LocalizationProvider,
                        {
                            localization = React.useMemo(
                                function() -- Line: 28; upvalues: Localization (upval), u10 (val)
                                    return Localization.new(u10)
                                end,
                                {u10}
                            ),
                        },
                        {
                            OverlayProvider = if v1 == nil then
                                nil
                            else
                                React.createElement(
                                    Foundation.OverlayProvider,
                                    {gui = v1},
                                    {Host = React.createElement(UniversalShareSheetHost)}
                                ),
                        }
                    ),
                }
            ),
        }
    )
end

return {
    mount = function(a1)
        -- Line: 59
        -- upvalues: ReactRoblox (val), React (val), UniversalShareSheetScreenGui (val)
        -- types: a1: userdata
        local Folder = Instance.new("Folder")
        Folder.Name = "UniversalShareSheetScreenGuiRoot"
        Folder.Parent = a1
        local v1 = ReactRoblox.createRoot(Folder)

        v1:render((React.createElement(UniversalShareSheetScreenGui)))

        return v1
    end,
}