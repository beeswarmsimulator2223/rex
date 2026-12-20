-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.useLibraryItems
-- Decompile time: 10.29 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local React = require(BuildExperience.Parent.React)

require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)

local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local getLibraryMatches = require(script.Parent.getLibraryMatches)

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 7
    -- upvalues: React (val), getLibraryMatches (val), sendBuildExperienceEvent (val)
    -- types: a2: table, a4: string, a5: number, a6: string?, a7: string?
    local v1 = {a1, a3 or false, a4, a6 or false, a7 or false}
    local u16 = React.useMemo(
        function() -- Line: 16
            return {}
        end,
        v1
    )
    local v2, u21 = React.useState({key = u16, count = a5})
    local count = if v2.key ~= u16 then a5 else v2.count
    local v3 = getLibraryMatches(a2, a3, a4, a7, a4 ~= "")
    local u43 = #v3
    local v4 = table.move(
        v3,
        1,
        math.min(count, u43),
        1,
        {}
    )
    local u57 = count < u43
    local u65 = React.useRef({key = u16, count = count})
    local v5 = {u16, count, u43, a3 or false, a6 or false, a7 or false}

    React.useEffect(
        function()
            -- Line: 26
            -- upvalues: u65 (val), u16 (val), count (val), u43 (val), sendBuildExperienceEvent (upval), a6 (val)
            -- upvalues: a3 (val), a7 (val)
            local current = u65.current

            if current.key == u16 and current.count < count then
                local v1 = (math.min(count, u43)) - math.min(current.count, u43)

                if v1 > 0 then
                    sendBuildExperienceEvent(
                        "LIBRARY_LOAD_MORE",
                        {universeId = game.GameId, placeId = game.PlaceId},
                        {
                            surface = if a6 == nil then "Browser" else "Category",
                            kind = a3 or "All",
                            scope = if a7 == nil then "Root" else "Folder",
                            addedCount = tostring(v1),
                            visibleCount = tostring((math.min(count, u43))),
                        }
                    )
                end
            end

            u65.current = {key = u16, count = count}
        end,
        v5
    )

    v5 = {u16, count, a5, u57}

    return v4, u57,
        (React.useCallback(
            function() -- Line: 42; upvalues: u57 (val), u21 (val), u16 (val), count (val), a5 (val)
                if u57 then
                    u21({key = u16, count = count + a5})
                end
            end,
            v5
        ))
end