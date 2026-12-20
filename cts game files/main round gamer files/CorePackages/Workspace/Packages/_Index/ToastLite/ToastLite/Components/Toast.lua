-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ToastLite.ToastLite.Components.Toast
-- Decompile time: 5.52 ms

local Parent = script:FindFirstAncestor("ToastLite").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local ToastRodux = require(Parent.ToastRodux)
local UIBlox = require(Parent.UIBlox)
local Toast = UIBlox.App.Dialog.Toast
local Images = UIBlox.App.ImageSet.Images
local ToastType = ToastRodux.Enums.ToastType
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useStyle = UIBlox.Core.Style.useStyle
local v1 = {
    Info = Images["icons/logo/block"],
    Warning = Images["icons/status/alert"],
    Success = Images["icons/actions/accept"],
}
local u42 = {}
u42[ToastType.InformationMessage] = v1.Info
u42[ToastType.SuccessConfirmation] = v1.Success
u42[ToastType.NetworkingError] = v1.Warning
local u49 = {duration = 3, springOptions = {frequency = 4, damping = 1}}

local function selectCurrentMessage(a1) -- Line: 49
    return a1.currentToastMessages[1]
end

return function(a1)
    -- Line: 53
    -- upvalues: Cryo (val), u49 (val), useDispatch (val), useSelector (val), selectCurrentMessage (val), useStyle (val)
    -- upvalues: React (val), ToastRodux (val), ToastType (val), u42 (val), Toast (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u49, a1)
    local u8 = useDispatch()
    local u11 = useSelector(selectCurrentMessage)
    local Tokens = useStyle().Tokens
    local v2 = {u8}
    local u20 = React.useCallback(
        function() -- Line: 61; upvalues: u8 (val), ToastRodux (upval)
            u8(ToastRodux.Actions.RemoveCurrentToastMessage())
        end,
        v2
    )
    local v3 = {u11, u20}

    React.useEffect(
        function() -- Line: 73; upvalues: u11 (val), u20 (val)
            if u11 then
                if not next(u11) or not u11.toastTitle then
                    u20()
                end
            end
        end,
        v3
    )

    if u11 == nil then
        return nil
    end

    local toastType = u11.toastType

    return React.createElement(
        Toast,
        {
            show = true,
            duration = v1.duration,
            position = UDim2.new(0.5, 0, 0, Tokens.Size.Size_500),
            springOptions = v1.springOptions,
            toastContent = {
                iconImage = if toastType == nil then nil else u42[toastType],
                onActivated = if toastType ~= ToastType.QuickLaunchError then
                    nil
                else
                    function() -- Line: 66; upvalues: u11 (val), u20 (val)
                        if u11 then
                            u20()
                        end
                    end,
                onDismissed = u20,
                sequenceNumber = u11.sequenceNumber,
                toastSubtitle = u11.toastSubtitle,
                toastTitle = u11.toastTitle,
            },
        }
    )
end