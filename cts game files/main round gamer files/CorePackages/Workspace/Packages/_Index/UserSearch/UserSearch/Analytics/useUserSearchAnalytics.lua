-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Analytics.useUserSearchAnalytics
-- Decompile time: 2.45 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("UserSearch").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Analytics = require(script.Parent.Analytics)

return function(a1)
    -- Line: 16
    -- upvalues: HttpService (val), React (val), Analytics (val), Cryo (val)
    -- types: a1: table?
    local userSearchSessionId

    if not a1 then
        userSearchSessionId = HttpService:GenerateGUID(false)
    else
        userSearchSessionId = a1.userSearchSessionId

        if not userSearchSessionId then
            userSearchSessionId = HttpService:GenerateGUID(false)
        end
    end

    return (React.useMemo(
        function() -- Line: 20; upvalues: Analytics (upval), Cryo (upval), a1 (val), userSearchSessionId (val)
            return Analytics({
                infoForAllEvents = Cryo.Dictionary.join(
                    a1 or {},
                    {userSearchSessionId = userSearchSessionId}
                ),
            })
        end,
        {a1, userSearchSessionId}
    ))
end