-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getThumbnailUrlAsync
-- Decompile time: 4.76 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local debug = (require(Parent.DataHydration.CreatorAgentChat)).debug
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise
local u25 = Url.THUMBNAILS_URL .. "v1/batch"

return function(a1, a2)
    -- Line: 29
    -- upvalues: debug (val), Promise (val), fetch (val), u25 (val), asPromise (val)
    -- types: a1: number, a2: string?
    local u2 = a2 or "420x420"
    debug.log(
        "info",
        "thumbnail_url polling",
        {assetId = a1}
    )

    return Promise.new(function(a1_2, a2)
        -- Line: 34
        -- upvalues: fetch (upval), u25 (upval), a1 (val), u2 (val), asPromise (upval), debug (upval)
        local poll
        local u2_2 = 0

        function poll(a1_3)
            -- Line: 37
            -- upvalues: fetch (upval), u25 (upval), a1 (upval), u2 (upval), asPromise (upval), a2 (val), debug (upval)
            -- upvalues: a1_2 (val), u2_2 (ref), poll (val)
            -- types: a1_3: number
            local v1 = fetch({
                method = "POST",
                analyticsKey = "build-experience.get-thumbnail-url",
                url = u25,
                body = {{type = "Asset", format = "Png", targetId = a1, size = u2}},
                decode = function(a1) -- Line: 50
                    return a1
                end,
            })
            ;((asPromise(v1)):andThen(function(a1_4)
                -- Line: 56
                -- upvalues: a2 (upval), debug (upval), a1 (upval), a1_2 (upval), u2_2 (upval), poll (upval), a1_3 (val)
                local data = a1_4 and a1_4.data

                if data and #data ~= 0 then
                    local v1 = data[1]

                    if v1.state == "Completed" then
                        debug.log(
                            "info",
                            "thumbnail_url completed",
                            {assetId = a1}
                        )

                        a1_2({status = "completed", imageUrl = v1.imageUrl})

                        return
                    end

                    if v1.state == "InReview" then
                        u2_2 = u2_2 + 1

                        if not (u2_2 >= 5) then
                            task.delay(
                                2,
                                function() -- Line: 73; upvalues: poll (upval), a1_3 (upval)
                                    poll(a1_3 + 1)
                                end
                            )
                            return
                        end

                        debug.log(
                            "warn",
                            "thumbnail_url in_review timeout",
                            {assetId = a1}
                        )

                        a1_2({status = "in_review", assetId = a1})

                        return
                    end

                    if v1.state ~= "Pending" then
                        a2((("Thumbnail failed: %*"):format(v1.state)))
                        return
                    end

                    if not (a1_3 >= 15) then
                        task.delay(
                            2,
                            function() -- Line: 82; upvalues: poll (upval), a1_3 (upval)
                                poll(a1_3 + 1)
                            end
                        )
                        return
                    end

                    debug.log(
                        "warn",
                        "thumbnail_url timed out",
                        {assetId = a1}
                    )

                    a2("Thumbnail generation timed out")

                    return
                end

                a2("No thumbnail data returned")
            end)):catch(function(a1) -- Line: 90; upvalues: a2 (upval)
                a2(a1)
            end)
        end

        poll(1)
    end)
end