-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateDownToNotifications
-- Decompile time: 0.76 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ArgCheck = require(Parent.ArgCheck)
local NavigateDown = require(NavigationRodux.Thunks.NavigateDown)
local AppPage = (require(Parent.RobloxAppEnums)).AppPage

return function(a1) -- Line: 10; upvalues: ArgCheck (val), NavigateDown (val), AppPage (val)
    ArgCheck.isTypeOrNil(a1, "function", "onClose")
    return NavigateDown({name = AppPage.Notifications, extraProps = {onClose = a1}})
end