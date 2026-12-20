-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Hooks.useAudioMetadata
-- Decompile time: 2.79 ms

local Songbird = script:FindFirstAncestor("Songbird")
local ReactUtils = require(Songbird.Parent.ReactUtils)
local React = require(Songbird.Parent.React)

require(Songbird.types)

local getAudioMetadataAsync = require(Songbird.Requests.getAudioMetadataAsync)
local useAsync = ReactUtils.useAsync
local useState = React.useState
local useEffect = React.useEffect
local useCallback = React.useCallback

return function(a1)
    -- Line: 19
    -- upvalues: useState (val), useAsync (val), getAudioMetadataAsync (val), useCallback (val), useEffect (val)
    -- types: a1: table
    local u3, u4 = useState({})
    local v1 = {table.unpack(a1)}
    local u11 = useAsync(
        function() -- Line: 25; upvalues: a1 (val), getAudioMetadataAsync (upval)
            if #a1 > 0 then
                return getAudioMetadataAsync(a1)
            end

            return {}
        end,
        v1
    )
    local v2 = {u3}
    local v3 = useCallback(
        function() -- Line: 33; upvalues: u3 (val)
            return u3
        end,
        v2
    )
    local v4 = {u3}
    v1 = useCallback(
        function(a1) -- Line: 37; upvalues: u3 (val)
            return u3[tostring(a1)]
        end,
        v4
    )
    local v5 = {u11}

    useEffect(
        function() -- Line: 41; upvalues: u11 (val), u4 (val)
            if u11.status == "ok" and #u11.value > 0 then
                u4(function(a1) -- Line: 43; upvalues: u11 (upval)
                    local v1 = table.clone(a1)

                    for i, j in u11.value do
                        v1[j.AssetId] = j
                    end

                    return v1
                end)
            end
        end,
        v5
    )

    return {getAll = v3, getByAssetId = v1}
end