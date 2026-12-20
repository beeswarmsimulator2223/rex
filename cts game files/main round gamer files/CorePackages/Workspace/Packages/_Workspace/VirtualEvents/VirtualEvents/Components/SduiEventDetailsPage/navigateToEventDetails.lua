-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.navigateToEventDetails
-- Decompile time: 1.75 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiLoadTimer = (require(Parent.SduiSharedUtilities)).SduiLoadTimer
local fetchEventDetailsPage = require(script.Parent.fetchEventDetailsPage)

return function(a1, a2, a3, a4)
    -- Line: 16
    -- upvalues: SduiLoadTimer (val), AppPage (val), fetchEventDetailsPage (val)
    -- types: a1: table, a2: string, a3: string?, a4: string?
    local v1 = SduiLoadTimer.createLoadTimer(AppPage.EventDetails)
    v1.start("navigate")
    fetchEventDetailsPage(a2, v1)

    a1.navigate(
        AppPage.EventDetails,
        {extraProps = {eventId = a2, pageTimer = v1, universeId = a3, referralSource = a4}}
    )
end