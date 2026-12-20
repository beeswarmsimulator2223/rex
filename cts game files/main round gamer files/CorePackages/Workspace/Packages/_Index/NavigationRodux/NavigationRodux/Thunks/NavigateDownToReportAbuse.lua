-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.NavigateDownToReportAbuse
-- Decompile time: 1.10 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ArgCheck = require(Parent.ArgCheck)
local NavigateDown = require(NavigationRodux.Thunks.NavigateDown)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local AppPage = RobloxAppEnums.AppPage
local UrlBuilder = UrlBuilder_2.UrlBuilder

return function(a1, a2, a3) -- Line: 12; upvalues: ArgCheck (val), NavigateDown (val), AppPage (val), UrlBuilder (val)
    ArgCheck.isInTypes(
        a1,
        {"string", "number"},
        "userId"
    )

    ArgCheck.isInTypes(
        a2,
        {"string", "number"},
        "conversationId"
    )

    ArgCheck.isTypeOrNil(a3, "function", "onClose")

    return NavigateDown({
        name = AppPage.ReportAbuse,
        detail = UrlBuilder.user.report({userId = a1, conversationId = a2}),
        extraProps = {onClose = a3},
    })
end