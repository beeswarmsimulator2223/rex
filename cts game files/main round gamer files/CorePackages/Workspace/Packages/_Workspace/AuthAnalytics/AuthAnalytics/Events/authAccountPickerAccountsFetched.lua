-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authAccountPickerAccountsFetched
-- Decompile time: 1.22 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4)
    -- Line: 4
    -- upvalues: checkAndSendEvent (val)
    -- types: a1: string, a2: table, a3: table, a4: table
    checkAndSendEvent(
        a1,
        "authAccountPickerAccountsFetched",
        {
            validSessionUserIds = ("[%*]"):format((table.concat(a2, ","))),
            shownUserIds = ("[%*]"):format((table.concat(a3, ","))),
            appStoragePreviousUserIds = ("[%*]"):format((table.concat(a4, ","))),
        }
    )
end