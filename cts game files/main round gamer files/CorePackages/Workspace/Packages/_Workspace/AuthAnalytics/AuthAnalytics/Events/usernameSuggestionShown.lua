-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.usernameSuggestionShown
-- Decompile time: 1.98 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4)
    -- Line: 7
    -- upvalues: checkAndSendEvent (val)
    -- types: a1: string, a2: string, a3: table, a4: string
    assert(type(a3) == "table", "Expected suggestions to be a table")

    checkAndSendEvent(
        a1,
        "usernameSuggestionShown",
        {state = a2, suggestions = ("[%*]"):format((table.concat(a3, ","))), field = a4}
    )
end