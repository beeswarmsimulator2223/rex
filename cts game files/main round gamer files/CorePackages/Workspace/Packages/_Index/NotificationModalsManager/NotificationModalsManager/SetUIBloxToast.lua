-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationModalsManager.NotificationModalsManager.SetUIBloxToast
-- Decompile time: 2.73 ms

local Parent = script.Parent.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)
local Toast = UIBlox.App.Dialog.Toast
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.InExperienceLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local StyleProviderWithDefaultTheme = require(Parent.Style).StyleProviderWithDefaultTheme
local u36 = nil

local function u37(a1)
    -- Line: 19
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), Toast (val)
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            StyleProvider = React.createElement(
                StyleProviderWithDefaultTheme,
                {},
                {
                    ToastWrapper = React.createElement(
                        "ScreenGui",
                        {
                            IgnoreGuiInset = true,
                            ResetOnSpawn = false,
                            DisplayOrder = 12,
                            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                        },
                        {
                            Toast = React.createElement(
                                Toast,
                                {duration = 3, toastContent = a1}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local function u38(a1)
    -- Line: 45
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), Toast (val)
    -- types: a1: table
    return React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            StyleProvider = React.createElement(
                StyleProviderWithDefaultTheme,
                {},
                {
                    ToastWrapper = React.createElement(
                        "ScreenGui",
                        {
                            IgnoreGuiInset = true,
                            ResetOnSpawn = false,
                            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                            DisplayOrder = a1.displayOrder or 12,
                        },
                        {
                            Toast = React.createElement(
                                Toast,
                                {duration = 3, toastContent = a1.toastContent}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

return function(a1, a2)
    -- Line: 66
    -- upvalues: u36 (ref), ReactRoblox (val), FFlagKeepSideSheetOpenBesideMenu (val), React (val), u38 (val), u37 (val)
    -- types: a2: number?
    if not u36 then
        local Folder = Instance.new("Folder")
        Folder.Name = "UIBloxToast"
        Folder.Parent = game:GetService("CoreGui")
        u36 = ReactRoblox.createRoot(Folder)
    end

    if FFlagKeepSideSheetOpenBesideMenu then
        u36:render(
            (React.createElement(
                u38,
                {toastContent = a1, displayOrder = a2}
            ))
        )
        return
    end

    u36:render((React.createElement(u37, a1)))
end