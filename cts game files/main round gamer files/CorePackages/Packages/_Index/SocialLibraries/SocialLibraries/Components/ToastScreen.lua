-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.ToastScreen
-- Decompile time: 3.31 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local t = dependencies.t
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local Toast = UIBlox.App.Dialog.Toast
local validateColorInfo = UIBlox.Style.Validator.validateColorInfo
local v1 = Roact.PureComponent:extend("ToastScreen")
v1.defaultProps = {}
local u64 = t.strictInterface({
    toastTitle = t.optional(t.string),
    toastSubtitle = t.optional(t.string),
    iconColorStyle = t.optional(validateColorInfo),
    iconImage = t.optional(t.union(t.table, t.string)),
    iconSize = t.optional(t.Vector2),
    swipeUpDismiss = t.optional(t.boolean),
    onAppeared = t.optional(t.callback),
    onActivated = t.optional(t.callback),
    onDismissed = t.optional(t.callback),
    hideIcon = t.optional(t.boolean),
})
local u88 = t.strictInterface({
    toastContent = t.optional(t.table),
    anchorPoint = t.optional(t.Vector2),
    duration = t.optional(t.integer),
    layoutOrder = t.optional(t.integer),
    position = t.optional(t.UDim2),
    size = t.optional(t.UDim2),
    show = t.optional(t.boolean),
})

function v1.init(a1) -- Line: 41; upvalues: u88 (val), u64 (val), Images (val), IconSize (val)
    a1.hasToastChanged = false

    function a1.getToastProps(a1_2)
        -- Line: 44
        -- upvalues: u88 (upval), u64 (upval), Images (upval), IconSize (upval), a1 (val)
        local toastContent = a1_2.toastContent

        if not toastContent then
            toastContent = {}
        end

        assert((u88(a1_2)))
        assert((u64(toastContent)))

        return {
            toastContent = {
                toastTitle = toastContent.toastTitle or "",
                toastSubtitle = toastContent.toastSubtitle,
                iconColorStyle = toastContent.iconColorStyle,
                iconImage = if toastContent.hideIcon then
                    nil
                else
                    toastContent.iconImage or Images["icons/status/alert"],
                iconSize = if toastContent.hideIcon then
                    nil
                else
                    toastContent.iconSize
                        or Vector2.new(IconSize.Regular, IconSize.Regular),
                swipeUpDismiss = toastContent.swipeUpDismiss,
                onAppeared = function() -- Line: 62; upvalues: toastContent (val), a1 (upval)
                    if toastContent.onAppeared then
                        toastContent.onAppeared()
                    end

                    a1.hasToastChanged = false
                end,
                onActivated = toastContent.onActivated,
                onDismissed = function() -- Line: 69; upvalues: toastContent (val), a1 (upval)
                    if toastContent.onDismissed then
                        toastContent.onDismissed()
                    end

                    if not a1.hasToastChanged then
                        a1.props.navigation.goBack()
                    end
                end,
            },
            anchorPoint = a1_2.anchorPoint,
            duration = a1_2.duration or 2,
            layoutOrder = a1_2.layoutOrder,
            position = a1_2.position,
            size = a1_2.size,
            show = a1_2.show,
        }
    end
end

function v1.render(a1) -- Line: 90; upvalues: Roact (val), Toast (val)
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

function v1.didUpdate(a1, a2, a3) -- Line: 98
    a1.hasToastChanged = true
end

return v1