-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.AppToastNotificationContainer
-- Decompile time: 2.31 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local ExperienceService_2 = require(Parent.ExperienceService)
local ToastNotificationWrapper = require(Parent_2.ToastNotificationWrapper)
local ExperienceService = ExperienceService_2.ExperienceService

return function(a1)
    -- Line: 14
    -- upvalues: React (val), ExperienceService (val), ToastNotificationWrapper (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    React.useEffect(
        function() -- Line: 16; upvalues: ExperienceService (upval), u5 (val)
            ExperienceService:RegisterForExperienceJoin(function() -- Line: 17; upvalues: u5 (upval)
                u5(true)
            end)

            ExperienceService:RegisterForExperienceLeave(function() -- Line: 20; upvalues: u5 (upval)
                u5(false)
            end)
        end,
        {}
    )

    return not v1
        and React.createElement(
            ToastNotificationWrapper,
            {renderLocation = "universalApp", displayOrder = a1.displayOrder}
        )
end