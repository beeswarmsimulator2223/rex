-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.SduiEventDetailsPage.fetchEventDetailsPage
-- Decompile time: 2.21 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getEventDetailsUrl = require(script.Parent.getEventDetailsUrl)
local getEventDetailsPageKey = require(script.Parent.getEventDetailsPageKey)

return function(a1, a2)
    -- Line: 13
    -- upvalues: getEventDetailsUrl (val), Parent (val), getSduiApiStore (val), SduiResponseType (val), AppPage (val)
    -- upvalues: getEventDetailsPageKey (val)
    -- types: a1: string
    local v1 = getEventDetailsUrl(a1)
    local experience_event_details_page = (require(Parent.ServiceContractsProto)).apppageplatform.experienceevents.experience_event_details_page

    ;(getSduiApiStore()).fetchIfNeeded({
        responseType = SduiResponseType.Protobuf,
        url = v1,
        surfaceKey = AppPage.EventDetails,
        configKey = getEventDetailsPageKey(a1),
        loadTimer = a2,
        apiProto = experience_event_details_page.ExperienceEventDetailsPageResponse,
    })
end