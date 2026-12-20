-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceEvents.ExperienceEventTypes
-- Decompile time: 0.87 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)
require(Parent.Signals)

return {
    EventStatus = {
        Upcoming = "Upcoming",
        UpcomingImminent = "UpcomingImminent",
        Ongoing = "Ongoing",
        ElapsedImminent = "ElapsedImminent",
        Elapsed = "Elapsed",
    },
    EventRsvpTypes = {Going = "going", NotGoing = "notGoing", Maybe = "maybe"},
}