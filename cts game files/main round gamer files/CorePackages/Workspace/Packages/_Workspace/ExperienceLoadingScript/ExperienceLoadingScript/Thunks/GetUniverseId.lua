-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Thunks.GetUniverseId
-- Decompile time: 3.51 ms

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local SetUniverseId = require(ExperienceLoadingScript.Actions.SetUniverseId)
local Url = (require(Parent.Http)).Url

return function(a1, a2) -- Line: 6; upvalues: SetUniverseId (val), Url (val)
    local function u2(a1) -- Line: 7; upvalues: SetUniverseId (upval)
        local PlaceId = game.PlaceId
        local GameId = game.GameId

        while true do
            if PlaceId <= 0 then
                wait()

                PlaceId = game.PlaceId
                GameId = game.GameId
                continue
            end

            if not (GameId <= 0) then
                break
            end

            wait()

            PlaceId = game.PlaceId
            GameId = game.GameId
        end

        a1:dispatch(
            (SetUniverseId({universeId = GameId, placeId = PlaceId}))
        )
    end

    return function(a1_2) -- Line: 23; upvalues: a2 (val), Url (upval), a1 (val), SetUniverseId (upval), u2 (val)
        coroutine.wrap(function()
            -- Line: 24
            -- upvalues: a2 (upval), Url (upval), a1 (upval), a1_2 (val), SetUniverseId (upval), u2 (upval)
            local u0 = a2
            local GameId = game.GameId

            if not (u0 > 0) or not (GameId <= 0) then
                u2(a1_2)
            else
                local v1 = string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, u0)
                ;(a1(v1, "GET")):andThen(
                    function(a1)
                        -- Line: 31
                        -- upvalues: GameId (ref), a1_2 (upval), SetUniverseId (upval), u0 (val), u2 (upval)
                        if a1 and a1.responseBody then
                            GameId = a1.responseBody.universeId

                            if GameId and GameId >= 0 then
                                a1_2:dispatch(
                                    (SetUniverseId({universeId = GameId, placeId = u0}))
                                )
                                return
                            end
                        end

                        u2(a1_2)
                    end,
                    function(a1) -- Line: 44; upvalues: u2 (upval), a1_2 (upval)
                        u2(a1_2)
                    end
                )
            end
        end)()
    end
end