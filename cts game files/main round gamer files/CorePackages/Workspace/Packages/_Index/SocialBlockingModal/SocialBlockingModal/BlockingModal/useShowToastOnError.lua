-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialBlockingModal.SocialBlockingModal.BlockingModal.useShowToastOnError
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("SocialBlockingModal").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SetCurrentToastMessage = (require(Parent.ToastRodux)).Actions.SetCurrentToastMessage

return function()
    -- Line: 17
    -- upvalues: useDispatch (val), useLocalization (val), React (val), SetCurrentToastMessage (val)
    local u1 = useDispatch()
    local u4 = useLocalization({
        somethingIsWrongToast = "Feature.Toast.NetworkingError.SomethingIsWrong",
        blockLimitReachedToast = "Feature.Profile.Message.BlockError",
        blocktargetAlreadyBlockedToast = "Feature.Friends.Error.TargetAlreadyBlockedError",
    })

    return React.useCallback(
        function(a1) -- Line: 25; upvalues: u1 (val), SetCurrentToastMessage (upval), u4 (val); types: a1: table?
            local v1 = a1 and a1.Body and tonumber(a1.Body) or nil

            if v1 == 1 then
                u1(
                    SetCurrentToastMessage({isLocalized = true, toastMessage = u4.blocktargetAlreadyBlockedToast})
                )
                return
            end

            if v1 == 2 then
                u1(
                    SetCurrentToastMessage({isLocalized = true, toastMessage = u4.blockLimitReachedToast})
                )
                return
            end

            u1(
                SetCurrentToastMessage({isLocalized = true, toastMessage = u4.somethingIsWrongToast})
            )
        end,
        {u1, u4}
    )
end