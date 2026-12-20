-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Hooks.usePostThumbnail
-- Decompile time: 3.41 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommonNetworking = require(Parent_2.Networking).CapturesCommonNetworking
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local AssetType = require(Parent_2.Enums.AssetType)
local ThumbnailState = require(Parent_2.Enums.ThumbnailState)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useState = React.useState
local u32 = game:DefineFastInt("ContentPostsThumbnailsInitialDelayTimeMs", 100)
local u38 = game:DefineFastInt("ContentPostsThumbnailsMaxRetries", 10)

local function makeThumbnailRequest(a1, a2, a3)
    -- Line: 20
    -- upvalues: CapturesCommonNetworking (val), AssetType (val), ThumbnailState (val)
    -- types: a2: number, a3: string
    return ((a1(
        (CapturesCommonNetworking.GetThumbnailByAssetId.API({assetId = a2, assetType = AssetType.Screenshot, size = a3}))
    )):andThen(function(a1) -- Line: 26; upvalues: ThumbnailState (upval)
        local v1 = a1.responseBody.data[1]

        if v1.imageUrl and v1.imageUrl ~= "" and v1.state == ThumbnailState.Completed then
            return v1.imageUrl
        end

        return nil
    end)):catch(function(a1) -- Line: 38
        return nil
    end):await()
end

return function(a1, a2, a3)
    -- Line: 44
    -- upvalues: useDispatch (val), useState (val), useEffect (val), u32 (val), u38 (val), makeThumbnailRequest (val)
    -- types: a1: number?, a2: number, a3: number
    local u4 = useDispatch()
    local v1, u8 = useState("")
    local v2, u12 = useState(false)
    local u20 = (tostring(a2)) .. "x" .. tostring(a3)
    local v3 = {a1, u20}

    useEffect(
        function()
            -- Line: 52
            -- upvalues: u32 (upval), u38 (upval), u12 (val), u8 (val), a1 (val), makeThumbnailRequest (upval), u4 (val)
            -- upvalues: u20 (val)
            local u0 = false
            local u1 = u32
            local u2 = u38

            u12(false)
            u8("")

            if not a1 then
                return
            end

            task.spawn(function()
                -- Line: 64
                -- upvalues: u0 (ref), u2 (ref), makeThumbnailRequest (upval), u4 (upval), a1 (upval), u20 (upval)
                -- upvalues: u8 (upval), u12 (upval), u1 (ref)
                local v1, v2

                while not u0 do
                    if not (u2 > 0) then
                        break
                    end

                    v1, v2 = makeThumbnailRequest(u4, a1, u20)

                    if u0 then
                        break
                    end

                    if v1 and v2 then
                        u8(v2)
                        u12(true)

                        return
                    end

                    task.wait(u1 / 1000)

                    u1 = u1 * 2
                    u2 = u2 - 1
                end
            end)

            return function() -- Line: 84; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v3
    )

    return v1, v2
end