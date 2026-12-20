-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.Enums
-- Decompile time: 2.02 ms

require(script.Parent.Types)

local Parent = (script:FindFirstAncestor("WhatsNew")).Parent
local Foundation = require(Parent.Foundation)
local v1 = {WhatsNew = "whatsNew", Onboarding = "onboarding"}

return {
    TourType = v1,
    TourTypeList = {v1.Onboarding, v1.WhatsNew},
    WhatsNewSurface = {Idle = "idle", TourTip = "tourTip", WaitingForAnchor = "waitingForAnchor"},
    PopoverSide = Foundation.Enums.PopoverSide,
    PopoverAlign = Foundation.Enums.PopoverAlign,
}