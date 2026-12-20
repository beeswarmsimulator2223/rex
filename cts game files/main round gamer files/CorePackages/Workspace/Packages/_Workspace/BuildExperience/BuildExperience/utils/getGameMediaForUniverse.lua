-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getGameMediaForUniverse
-- Decompile time: 3.84 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local getGameMediaStore = (require(Parent.DataHydration)).Game.getGameMediaStore

return function(a1) -- Line: 22; upvalues: React (val), getGameMediaStore (val), Signals (val); types: a1: number
    local u11, u12 = React.useState(getGameMediaStore().getAndFetchGameMedia((tostring(a1))).data)
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 26; upvalues: Signals (upval), getGameMediaStore (upval), a1 (val), u12 (val)
            local u3 = Signals.createEffect(function(a1_2)
                -- Line: 27
                -- upvalues: getGameMediaStore (upval), a1 (upval), u12 (upval)
                local v1 = (getGameMediaStore(a1_2)).getAndFetchGameMedia((tostring(a1)))
                u12(v1.data(a1_2))
            end)
            return function() -- Line: 31; upvalues: u3 (val)
                u3()
            end
        end,
        v1
    )

    v1 = {a1}
    local v2 = {u11}

    return {
        icon = React.useMemo(
            function() -- Line: 36; upvalues: a1 (val)
                return string.format("rbxthumb://type=GameIcon&id=%d&w=512&h=512", a1)
            end,
            v1
        ),
        thumbnails = React.useMemo(
            function() -- Line: 40; upvalues: u11 (val)
                local v1

                if not u11 then
                    return {}
                end

                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in u11, v3, v4 do
                    v1 = tostring(j.videoId or j.imageId)

                    if j.videoId then
                        table.insert(
                            v2,
                            {
                                id = v1,
                                mediaType = "video",
                                assetSource = "rbxassetid://" .. tostring(j.videoId),
                                assetResourceName = if not j.imageId then nil else ("assets/%*"):format(j.imageId),
                            }
                        )
                    elseif j.imageId then
                        table.insert(
                            v2,
                            {
                                id = v1,
                                mediaType = "image",
                                assetSource = "rbxassetid://" .. tostring(j.imageId),
                                assetResourceName = if not j.imageId then nil else ("assets/%*"):format(j.imageId),
                            }
                        )
                    end
                end

                return v2
            end,
            v2
        ),
    }
end