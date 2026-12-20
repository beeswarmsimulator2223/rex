-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateDownToViewUserProfile
-- Decompile time: 0.91 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ArgCheck = require(Parent.ArgCheck)
local NavigateDown = require(NavigationRodux.Thunks.NavigateDown)
local AppPage = (require(Parent.RobloxAppEnums)).AppPage

return function(a1, a2) -- Line: 10; upvalues: ArgCheck (val), NavigateDown (val), AppPage (val)
    ArgCheck.isInTypes(
        a1,
        {"string", "number"},
        "userId"
    )

    ArgCheck.isTypeOrNil(a2, "function", "onClose")

    return NavigateDown({name = AppPage.ViewUserProfile, detail = a1, extraProps = {onClose = a2}})
end