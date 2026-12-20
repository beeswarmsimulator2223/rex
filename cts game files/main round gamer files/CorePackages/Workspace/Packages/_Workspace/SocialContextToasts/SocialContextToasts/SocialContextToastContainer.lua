-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialContextToasts.SocialContextToasts.SocialContextToastContainer
-- Decompile time: 10.20 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local SocialContextToasts = script:FindFirstAncestor("SocialContextToasts")
local Parent = SocialContextToasts.Parent
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local SocialContextToastDispatcher = require(SocialContextToasts.SocialContextToastDispatcher)
local ToastRoot = require(SocialContextToasts.ToastRoot)
local ToastTypes = require(SocialContextToasts.Enums.ToastTypes)
local ConfirmationModalRoot = require(SocialContextToasts.ConfirmationModalRoot)
local DisplayOrder = require(Parent.DisplayOrder)
local ReactRoblox = require(Parent.ReactRoblox)
local React = require(Parent.React)
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local Cryo = require(Parent.Cryo)
local DisplayOrderEnum = DisplayOrder.DisplayOrderEnum
local StyleProviderWithDefaultTheme = require(Parent.Style).StyleProviderWithDefaultTheme

local function renderWithStyleProvider(a1) -- Line: 27; upvalues: React (val), StyleProviderWithDefaultTheme (val)
    return React.createElement(
        StyleProviderWithDefaultTheme,
        {},
        a1
    )
end

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: CoreGui (val), ToastTypes (val), Rodux (val), Cryo (val), React (val), RoactRodux (val)
    -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val), DisplayOrderEnum (val)
    -- upvalues: SocialContextToastDispatcher (val), ToastRoot (val), ConfirmationModalRoot (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), ReactRoblox (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "SocialContextToast"
    Folder.Parent = CoreGui
    local v1 = {ToastContent = {toastType = ToastTypes.None}}
    local v2 = React.createElement(
        RoactRodux.StoreProvider,
        {
            store = Rodux.Store.new(
                Rodux.createReducer(
                    {},
                    {
                        SetToastContent = function(a1, a2) -- Line: 48; upvalues: Cryo (upval)
                            return (Cryo.Dictionary.join(
                                a1,
                                {ToastContent = a2.toastContent}
                            ))
                        end,
                        SetConfirmationModal = function(a1, a2) -- Line: 54; upvalues: Cryo (upval)
                            return (Cryo.Dictionary.join(
                                a1,
                                {
                                    ConfirmationModal = {
                                        isOpen = a2.isConfirmationModalOpen,
                                        closeCallback = a2.closeCallback,
                                    },
                                }
                            ))
                        end,
                    }
                ),
                v1,
                {Rodux.thunkMiddleware}
            ),
        },
        {
            StyleProvider = React.createElement(
                StyleProviderWithDefaultTheme,
                {},
                {
                    LocalizationProvider = React.createElement(
                        LocalizationProvider,
                        {
                            localization = Localization.new(LocalizationService.RobloxLocaleId),
                        },
                        {
                            SocialContextToastGUI = React.createElement(
                                "ScreenGui",
                                {
                                    DisplayOrder = DisplayOrderEnum.SocialContextToastContainer,
                                    ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
                                },
                                {
                                    ToastDispatcher = React.createElement(
                                        SocialContextToastDispatcher,
                                        {services = a1, gameId = a2, placeId = a3}
                                    ),
                                    ToastRoot = React.createElement(
                                        ToastRoot,
                                        {
                                            analyticsProps = {
                                                eventIngest = a1.eventIngest,
                                                gameId = a2,
                                                placeId = a3,
                                            },
                                        }
                                    ),
                                    ConfirmationModalRoot = React.createElement(ConfirmationModalRoot),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )

    ReactRoblox.createRoot(Folder):render(v2)

    return v2
end