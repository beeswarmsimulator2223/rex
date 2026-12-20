-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.useUpdatePlaytestSettingsUpsell
-- Decompile time: 4.49 ms

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local UrlBuilder = (require(Parent.UrlBuilder)).UrlBuilder
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = Navigation.useNavigation
local useLocalization = Localization.Hooks.useLocalization
local AppPage = RobloxAppEnums.AppPage
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local DialogSize = Foundation.Enums.DialogSize

return function()
    -- Line: 26
    -- upvalues: useDispatch (val), useNavigation (val), useAppPolicy (val), useLocalization (val), React (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val), DialogSize (val), CloseCentralOverlay (val)
    -- upvalues: AppPage (val), UrlBuilder (val)
    local u1 = useDispatch()
    local u3 = useNavigation()
    local u6 = useAppPolicy(function(a1) -- Line: 30
        return a1.getWebViewSupport()
    end)
    local u9 = useLocalization({
        title = "Feature.Build.Action.Settings",
        body = "Feature.Build.Message.UpdateSettingsToPlaytest",
        updateSettings = "Feature.Build.Action.OpenSettings",
        cancel = "Feature.Build.Action.Cancel",
        ok = "CommonUI.Controls.Action.OK",
    })

    return (React.useCallback(
        function()
            -- Line: 43
            -- upvalues: u1 (val), SetCentralOverlay (upval), CentralOverlayType (upval), u9 (val), u6 (val)
            -- upvalues: DialogSize (upval), CloseCentralOverlay (upval), u3 (val), AppPage (upval), UrlBuilder (upval)
            local v1 = u1
            local ConfirmationDialog = CentralOverlayType.ConfirmationDialog
            local v2 = {
                orientButtonsVertically = true,
                showCloseButton = false,
                title = u9.title,
                body = u9.body,
                confirmButtonText = u9.updateSettings,
            }
            local cancel = if not u6 then u9.ok else u9.cancel
            v2.cancelButtonText = cancel
            v2.hideConfirmButton = not u6
            v2.size = DialogSize.Small

            function v2.onConfirm()
                -- Line: 54
                -- upvalues: u1 (upval), CloseCentralOverlay (upval), u3 (upval), AppPage (upval), UrlBuilder (upval)
                -- upvalues: u9 (upval)
                u1(CloseCentralOverlay())

                if u3 ~= nil then
                    u3.push(
                        AppPage.GenericWebPage,
                        {
                            detail = UrlBuilder.static.settings.account(),
                            extraProps = {title = u9.updateSettings},
                        }
                    )
                end
            end

            function v2.onCancel() -- Line: 65; upvalues: u1 (upval), CloseCentralOverlay (upval)
                u1(CloseCentralOverlay())
            end

            v1(SetCentralOverlay(ConfirmationDialog, v2))
        end,
        {
            u1,
            u3,
            u6,
            u9.title,
            u9.body,
            u9.updateSettings,
            u9.cancel,
            u9.ok,
        }
    ))
end