-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.EdpVideoEligibility.EdpVideoEligibilityContainer
-- Decompile time: 0.97 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
require(Parent.React)

local useEdpVideoEligibilityViewModel = require(script.Parent.useEdpVideoEligibilityViewModel)

return function(a1) -- Line: 13; upvalues: useEdpVideoEligibilityViewModel (val)
    local v1 = useEdpVideoEligibilityViewModel({momentId = a1.momentId, universeId = a1.universeId})

    if v1.status == "Loading" then
        return a1.loadingContent
    end

    if v1.status == "Eligible" then
        return a1.content
    end

    return nil
end