-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.useBuildPageImpression
-- Decompile time: 1.86 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return function(a1, a2, a3, a4)
    -- Line: 36
    -- upvalues: React (val), sendBuildExperienceEvent (val)
    -- types: a1: string, a2: table?, a3: boolean?, a4: table?
    local universeId = if a2 == nil then nil else a2.universeId
    local placeId = if a2 == nil then nil else a2.placeId
    local sessionId = if a2 == nil then nil else a2.sessionId
    local u16 = a3 ~= false
    local v1 = {a1, universeId, u16}

    React.useEffect(
        function()
            -- Line: 49
            -- upvalues: u16 (val), a1 (val), a4 (val), sendBuildExperienceEvent (upval), universeId (val)
            -- upvalues: placeId (val), sessionId (val)
            if not u16 then
                return
            end

            local v1 = {page = a1}
            v1.isInExperience = if game.GameId ~= 0 then "true" else "false"

            if a4 ~= nil then
                for i, j in a4 do
                    v1[i] = j
                end
            end

            sendBuildExperienceEvent(
                "PAGE_IMPRESSION",
                {universeId = universeId, placeId = placeId, conversationId = sessionId},
                v1
            )
        end,
        v1
    )
end