-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialToast.SocialToast.ToastScreen
-- Decompile time: 5.06 ms

local Parent = script:FindFirstAncestor("SocialToast").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useNavigation = (require(Parent.Navigation)).useNavigation
local useNavigationProps = (require(Parent.RobloxAppNavigation)).useNavigationProps
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local Toast = UIBlox.App.Dialog.Toast

return function()
    -- Line: 17
    -- upvalues: React (val), useNavigation (val), useNavigationProps (val), Images (val), IconSize (val), Toast (val)
    local u3 = React.useRef(false)
    local u5 = useNavigation()
    local u8 = useNavigationProps(function(a1, a2) -- Line: 20
        return {
            toastContent = a2.toastContent,
            anchorPoint = a2.anchorPoint,
            duration = a2.duration,
            layoutOrder = a2.layoutOrder,
            position = a2.position,
            size = a2.size,
            show = a2.show,
        }
    end)
    local useMemo = React.useMemo
    local v1 = {u8.toastContent}
    local v2 = useMemo(
        function() -- Line: 32; upvalues: u8 (val), Images (upval), IconSize (upval), u3 (val), u5 (val)
            return {
                toastTitle = u8.toastContent.toastTitle or "",
                toastSubtitle = u8.toastContent.toastSubtitle,
                iconColorStyle = u8.toastContent.iconColorStyle,
                iconImage = if u8.toastContent.shouldHideIcon then
                    nil
                else
                    u8.toastContent.iconImage or Images["icons/status/alert"],
                iconSize = if u8.toastContent.shouldHideIcon then
                    nil
                else
                    u8.toastContent.iconSize
                        or Vector2.new(IconSize.Regular, IconSize.Regular),
                swipeUpDismiss = u8.toastContent.swipeUpDismiss,
                onAppeared = function() -- Line: 44; upvalues: u8 (upval), u3 (upval)
                    if u8.toastContent.onAppeared then
                        u8.toastContent.onAppeared()
                    end

                    u3.current = false
                end,
                onActivated = u8.toastContent.onActivated,
                onDismissed = function() -- Line: 51; upvalues: u8 (upval), u3 (upval), u5 (upval)
                    if u8.toastContent.onDismissed then
                        u8.toastContent.onDismissed()
                    end

                    if not u3.current then
                        u5.goBack()
                    end
                end,
            }
        end,
        v1
    )

    React.useEffect(function() -- Line: 62; upvalues: u3 (val)
        u3.current = true
    end)

    return React.createElement(
        Toast,
        {
            toastContent = v2,
            anchorPoint = u8.anchorPoint,
            duration = u8.duration or 2,
            layoutOrder = u8.layoutOrder,
            position = u8.position,
            size = u8.size,
            show = u8.show,
        }
    )
end