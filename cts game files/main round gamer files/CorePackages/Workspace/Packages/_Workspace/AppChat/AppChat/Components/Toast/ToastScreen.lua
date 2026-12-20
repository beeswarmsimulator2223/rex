-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Toast.ToastScreen
-- Decompile time: 4.05 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local Toast = UIBlox.App.Dialog.Toast
local Logger = require(script.Parent.Logger)
local v1 = Roact.PureComponent:extend("ToastScreen")
v1.defaultProps = {}

function v1.init(a1) -- Line: 17; upvalues: Images (val), IconSize (val)
    a1.hasToastChanged = false

    function a1.getToastProps(a1_2) -- Line: 20; upvalues: Images (upval), IconSize (upval), a1 (val)
        local toastContent = a1_2.toastContent
        local v1 = {}
        local v2 = {
            toastTitle = toastContent.toastTitle,
            toastSubtitle = toastContent.toastSubtitle,
            iconColorStyle = toastContent.iconColorStyle,
            iconImage = if not a1_2.shouldHideIcon then
                toastContent.iconImage or Images["icons/status/alert"]
            else
                nil,
        }
        local iconSize = toastContent.iconSize
            or Vector2.new(IconSize.Regular, IconSize.Regular)
        v2.iconSize = iconSize
        v2.swipeUpDismiss = toastContent.swipeUpDismiss

        function v2.onAppeared() -- Line: 33; upvalues: toastContent (val), a1 (upval)
            if toastContent.onAppeared then
                toastContent.onAppeared()
            end

            a1.hasToastChanged = false
        end

        v2.onActivated = toastContent.onActivated

        function v2.onDismissed() -- Line: 40; upvalues: toastContent (val), a1 (upval)
            if toastContent.onDismissed then
                toastContent.onDismissed()
            end

            if not a1.hasToastChanged then
                a1.props.navigation.goBack()
            end
        end

        v1.toastContent = v2
        v1.anchorPoint = a1_2.anchorPoint
        v1.duration = a1_2.duration or 2
        v1.layoutOrder = a1_2.layoutOrder
        v1.position = a1_2.position
        v1.size = a1_2.size
        v1.show = a1_2.show

        return v1
    end
end

function v1.render(a1) -- Line: 61; upvalues: Roact (val), Toast (val)
    assert(type(a1.props.navigation) ~= "nil", "ToastScreen should be wrapped with Roact Navigation")
    return Roact.createElement(
        Toast,
        (a1.getToastProps(
            a1.props.navigation.getParam(
                "toastProps",
                {}
            )
        ))
    )
end

function v1.didUpdate(a1, a2, a3) -- Line: 69
    a1.hasToastChanged = true
end

function v1.didMount(a1) -- Line: 73; upvalues: Logger (val)
    Logger:info("{screen} mounted")
end

return v1