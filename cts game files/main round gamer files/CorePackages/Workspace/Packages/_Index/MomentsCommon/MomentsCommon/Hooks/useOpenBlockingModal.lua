-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useOpenBlockingModal
-- Decompile time: 2.66 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local Images = require(Parent.UIBlox).App.ImageSet.Images
local FFlagMomentsBlockingModalInOverlay = (require(Parent.SharedFlags)).FFlagMomentsBlockingModalInOverlay

return function(a1)
    -- Line: 36
    -- upvalues: useDispatch (val), React (val), AppPage (val), FFlagMomentsBlockingModalInOverlay (val)
    -- upvalues: SetCurrentToastMessage (val), Images (val)
    local u2 = useDispatch()
    local v1 = {a1, u2}
    local v2 = React.useCallback(
        function(a1_2)
            -- Line: 38
            -- upvalues: a1 (val), AppPage (upval), FFlagMomentsBlockingModalInOverlay (upval), u2 (val)
            -- upvalues: SetCurrentToastMessage (upval), Images (upval)
            -- types: a1_2: table
            a1.push(
                AppPage.BlockingModal,
                {
                    navProps = {
                        userId = a1_2.userId,
                        onBlockConfirmed = a1_2.onBlockConfirmed,
                        onBlockFailed = a1_2.onBlockFailed,
                        openReportUser = a1_2.openReportUser,
                        presentInOverlay = if not FFlagMomentsBlockingModalInOverlay then nil else true,
                        onBlockSuccess = function()
                            -- Line: 47
                            -- upvalues: u2 (upval), SetCurrentToastMessage (upval), Images (upval), a1_2 (val)
                            u2(
                                SetCurrentToastMessage({
                                    toastMessage = "Feature.Profile.Action.UserBlocked",
                                    toastIcon = Images["icons/actions/block"],
                                })
                            )

                            if a1_2.onBlockSucceeded ~= nil then
                                a1_2.onBlockSucceeded()
                            end
                        end,
                    },
                }
            )
        end,
        v1
    )

    if a1 ~= nil then
        return v2
    end

    return nil
end