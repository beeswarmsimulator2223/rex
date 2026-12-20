-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.useTrustedFriendsPlaytestUpsell
-- Decompile time: 5.00 ms

local Parent = script:FindFirstAncestor("BuildExperiencePlaytestLaunch").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = Navigation.useNavigation
local useLocalization = Localization.Hooks.useLocalization
local AppPage = RobloxAppEnums.AppPage
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local DialogSize = Foundation.Enums.DialogSize
local FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability = SharedFlags.FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability

return function(a1, a2)
    -- Line: 27
    -- upvalues: useDispatch (val), useNavigation (val), useLocalization (val), React (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), DialogSize (val), CloseCentralOverlay (val), AppPage (val)
    -- upvalues: FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability (val)
    -- types: a1: string?, a2: function
    local u3 = useDispatch()
    local u5 = useNavigation()
    local u8 = useLocalization({
        title = "Feature.Friends.TrustedFriend.Label.AddTrustedFriend",
        body = "Feature.Build.Message.TrustedFriendsRequiredForPlaytest",
        add = "Feature.Friends.Action.Add",
        cancel = "Feature.Build.Action.Cancel",
        ok = "CommonUI.Controls.Action.OK",
    })
    local u11 = false

    if u5 ~= nil then
        u11 = a1 ~= nil
    end

    return (React.useCallback(
        function()
            -- Line: 42
            -- upvalues: u3 (val), SetCentralOverlay (upval), CentralOverlayType (upval), u8 (val), u11 (val)
            -- upvalues: DialogSize (upval), CloseCentralOverlay (upval), u5 (val), AppPage (upval), a1 (val)
            -- upvalues: FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability (upval), a2 (val)
            local v1 = u3
            local ConfirmationDialog = CentralOverlayType.ConfirmationDialog
            local v2 = {
                showCloseButton = false,
                orientButtonsVertically = true,
                title = u8.title,
                body = u8.body,
                confirmButtonText = u8.add,
            }
            local cancel = if not u11 then u8.ok else u8.cancel
            v2.cancelButtonText = cancel
            v2.hideConfirmButton = not u11
            v2.size = DialogSize.Small

            function v2.onConfirm()
                -- Line: 53
                -- upvalues: u3 (upval), CloseCentralOverlay (upval), u11 (upval), u5 (upval), AppPage (upval)
                -- upvalues: a1 (upval), FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability (upval), a2 (upval)
                u3(CloseCentralOverlay())

                if u11 then
                    u5.push(
                        AppPage.TrustedContactsModal,
                        {
                            props = {
                                userId = a1,
                                onRequestAccepted = if not FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability then nil else a2,
                            },
                        }
                    )
                end
            end

            function v2.onCancel() -- Line: 66; upvalues: u3 (upval), CloseCentralOverlay (upval)
                u3(CloseCentralOverlay())
            end

            v1(SetCentralOverlay(ConfirmationDialog, v2))
        end,
        {
            u3,
            u5,
            a1,
            if not FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability then nil else a2,
            u11,
            u8.title,
            u8.body,
            u8.add,
            u8.cancel,
            u8.ok,
        }
    ))
end