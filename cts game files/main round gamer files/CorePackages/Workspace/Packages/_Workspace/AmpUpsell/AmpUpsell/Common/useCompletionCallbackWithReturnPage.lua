-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.useCompletionCallbackWithReturnPage
-- Decompile time: 1.81 ms

local AmpUpsell = script:FindFirstAncestor("AmpUpsell")
local Parent = AmpUpsell.Parent
local React = require(Parent.React)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local AppScreens = require(AmpUpsell.Common.AppScreens)

require(AmpUpsell.Common.Enums)

return function(a1, a2, a3) -- Line: 15; upvalues: React (val), UrlBase (val), AppScreens (val); types: a2: function
    return React.useCallback(
        function(a1_2, a2_2)
            -- Line: 20
            -- upvalues: a3 (val), UrlBase (upval), a1 (val), AppScreens (upval), a2 (val)
            -- types: a2_2: table
            if a3 and a3.returnPage then
                local v1 = (UrlBase.new("www")) .. "/" .. a3.returnPage
                a1.pop()

                a1.push(
                    AppScreens.GenericWebPage,
                    {detail = v1, extraProps = {titleKey = "CommonUI.Features.Label.Settings"}}
                )

                return
            end

            a2(a1_2, a2_2)
        end,
        {a3, a2, a1}
    )
end