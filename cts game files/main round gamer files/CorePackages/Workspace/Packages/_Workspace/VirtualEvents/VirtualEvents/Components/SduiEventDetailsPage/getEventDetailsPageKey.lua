-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.getEventDetailsPageKey
-- Decompile time: 0.83 ms

local Parent = (script:FindFirstAncestor("VirtualEvents")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

return function(a1) -- Line: 6; upvalues: AppPage (val); types: a1: string?
    if a1 == nil then
        return AppPage.EventDetails .. "-Unknown"
    end

    return AppPage.EventDetails .. "-" .. a1
end