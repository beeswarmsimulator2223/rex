-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.AccountSettingsQrDialog
-- Decompile time: 5.36 ms

local ContextActionService = game:GetService("ContextActionService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local QRCodeDisplay = require(Parent_2.QRCodeDisplay)
local FocusNavigationUtils = require(Parent_2.FocusNavigationUtils)
local InputHandlers = require(Parent_2.InputHandlers)

require(Parent_2.ReactFocusNavigation)

local FFlagAccountSettingsQrDialogFocusNavigation = require(Parent_2.SharedFlags).FFlagAccountSettingsQrDialogFocusNavigation
local AccountSettingsPage = require(Parent.AccountSettingsPage)
local translate = require(Parent.translate)
local Dialog = Foundation.Dialog
local View = Foundation.View
local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local u40 = {
    [Enum.KeyCode.ButtonB] = NavigateBack,
    [Enum.KeyCode.Escape] = NavigateBack,
}
local u45 = Enum.ContextActionPriority.High.Value + 1

local function useDialogFocusRoot(a1)
    -- Line: 43
    -- upvalues: React (val), NavigateBack (val), InputHandlers (val), ContextActionService (val), u45 (val)
    -- upvalues: FocusNavigationUtils (val), u40 (val)
    -- types: a1: function
    local v1 = {a1}
    local v2 = React.useMemo(
        function() -- Line: 44; upvalues: NavigateBack (upval), InputHandlers (upval), a1 (val)
            local v1 = {}
            local v2 = NavigateBack
            v1[v2] = {
                handler = InputHandlers.onRelease(function(a1_2) -- Line: 47; upvalues: a1 (upval)
                    a1()
                    a1_2:cancel()
                end),
            }

            return v1
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 56; upvalues: ContextActionService (upval), u45 (upval)
            local v1 = ContextActionService
            local v2 = u45
            local ButtonB = Enum.KeyCode.ButtonB
            local Escape = Enum.KeyCode.Escape

            v1:BindCoreActionAtPriority(
                "AccountSettingsQrDialogSinkBack",
                function() -- Line: 57
                    return Enum.ContextActionResult.Sink
                end,
                false,
                v2,
                ButtonB,
                Escape
            )

            return function() -- Line: 60; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("AccountSettingsQrDialogSinkBack")
            end
        end,
        {}
    )

    return FocusNavigationUtils.useFocusRoot({
        isAutoFocusRoot = true,
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
        eventMap = u40,
        eventHandlers = v2,
    })
end

return function(a1)
    -- Line: 73
    -- upvalues: AccountSettingsPage (val), FFlagAccountSettingsQrDialogFocusNavigation (val), useDialogFocusRoot (val)
    -- upvalues: React (val), Dialog (val), View (val), translate (val), QRCodeDisplay (val)
    -- types: a1: table
    return React.createElement(
        Dialog.Root,
        {
            hasBackdrop = true,
            disablePortal = false,
            testId = "--account-settings-qr-dialog",
            ref = if not FFlagAccountSettingsQrDialogFocusNavigation then
                nil
            else
                useDialogFocusRoot(a1.onClose),
            onClose = a1.onClose,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = AccountSettingsPage.getTitle(a1.page)}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 1},
                {
                    ContentView = React.createElement(
                        View,
                        {tag = "col size-full-0 auto-y gap-medium"},
                        {
                            DialogText = React.createElement(
                                Dialog.Text,
                                {
                                    LayoutOrder = 1,
                                    Text = translate("Feature.Settings.Description.AccountSettingsWebsite"),
                                }
                            ),
                            QRCodeContainer = React.createElement(
                                View,
                                {
                                    tag = "row size-full-0 auto-y align-x-center padding-y-large",
                                    LayoutOrder = 2,
                                },
                                {
                                    QRCode = React.createElement(
                                        QRCodeDisplay.DisplayQRCode,
                                        {
                                            sideLength = 240,
                                            ecLevel = QRCodeDisplay.ECLevels.EC_LEVEL_1,
                                            toEncode = AccountSettingsPage.getUrl(a1.page),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end