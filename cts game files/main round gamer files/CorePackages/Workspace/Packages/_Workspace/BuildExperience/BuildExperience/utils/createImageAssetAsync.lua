-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.createImageAssetAsync
-- Decompile time: 9.08 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local AssetService = game:GetService("AssetService")
local Players = game:GetService("Players")
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local getAssetUserAuthStore = (require(Parent.DataHydration.AssetUserAuth)).getAssetUserAuthStore
local debug = (require(Parent.DataHydration.CreatorAgentChat)).debug
local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function cropToSquareAsync(a1) -- Line: 19; upvalues: Promise (val), AssetService (val); types: a1: string
    return Promise.new(function(a1_2, a2) -- Line: 20; upvalues: AssetService (upval), a1 (val)
        local success, err = pcall(function() -- Line: 21; upvalues: AssetService (upval), a1 (upval)
            return AssetService:CreateEditableImageAsync((Content.fromUri(a1)))
        end)

        if success and err then
            local v1, v2, v3, v4, v5, v6, v7, v8
            local Size = err.Size
            local X = Size.X
            local Y = Size.Y
            local v9 = math.min(X, Y)
            local v10 = err:ReadPixelsBuffer(Vector2.new(math.floor((X - v9) / 2), (math.floor((Y - v9) / 2))), (Vector2.new(v9, v9)))

            err:Destroy()

            local v11 = v9 * v9 * 4
            local v12 = v11 + 54
            local v13 = buffer.create(v12)

            buffer.writeu8(v13, 0, 66)
            buffer.writeu8(v13, 1, 77)
            buffer.writeu32(v13, 2, v12)
            buffer.writeu32(v13, 6, 0)
            buffer.writeu32(v13, 10, 54)
            buffer.writeu32(v13, 14, 40)
            buffer.writei32(v13, 18, v9)

            local v14 = -v9
            buffer.writei32(v13, 22, v14)
            buffer.writeu16(v13, 26, 1)
            buffer.writeu16(v13, 28, 32)
            buffer.writeu32(v13, 30, 0)
            buffer.writeu32(v13, 34, v11)
            buffer.writeu32(v13, 38, 2835)
            buffer.writeu32(v13, 42, 2835)
            buffer.writeu32(v13, 46, 0)
            buffer.writeu32(v13, 50, 0)

            local v15 = v9 * v9 - 1

            for i = 0, v15 do
                v14 = i * 4
                v1 = i * 4 + 54
                v2 = buffer.readu8(v10, v14)
                v5 = v14 + 1
                v3 = buffer.readu8(v10, v5)
                v6 = v14 + 2
                v4 = buffer.readu8(v10, v6)
                v7 = v14 + 3
                v5 = buffer.readu8(v10, v7)

                buffer.writeu8(v13, v1, v4)

                v8 = v1 + 1
                buffer.writeu8(v13, v8, v3)

                v8 = v1 + 2
                buffer.writeu8(v13, v8, v2)

                v8 = v1 + 3
                buffer.writeu8(v13, v8, v5)
            end

            a1_2(buffer.tostring(v13))

            return
        end

        a2((("Failed to create EditableImage: %*"):format((tostring(err)))))
    end)
end

return function(a1, a2, a3, a4)
    -- Line: 87
    -- upvalues: Players (val), Promise (val), cropToSquareAsync (val), fetch (val), asPromise (val), debug (val)
    -- upvalues: getAssetUserAuthStore (val)
    -- types: a1: string, a2: string?, a3: boolean?, a4: table?
    local LocalPlayer = Players.LocalPlayer

    if not LocalPlayer then
        return Promise.reject("No local player")
    end

    local function getImageContent()
        -- Line: 98
        -- upvalues: a3 (val), cropToSquareAsync (upval), a1 (val), fetch (upval), asPromise (upval)
        if a3 then
            return cropToSquareAsync(a1)
        end

        local v1 = fetch({
            method = "GET",
            analyticsKey = "build-experience.download-thumbnail",
            responseEncoding = "protobuf",
            url = a1,
            decode = function(a1) -- Line: 107; types: a1: buffer
                return a1
            end,
        })

        return asPromise(v1):andThen(function(a1) -- Line: 111; types: a1: buffer
            return buffer.tostring(a1)
        end)
    end

    debug.log(
        "info",
        "create_image_asset starting",
        {cropSquare = a3}
    )

    return (((getImageContent()):andThen(function(a1)
        -- Line: 120
        -- upvalues: a3 (val), getAssetUserAuthStore (upval), a2 (val), a4 (val), LocalPlayer (val)
        -- types: a1: string
        local v1 = getAssetUserAuthStore()
        local v2 = {displayName = a2 or "Game Thumbnail"}

        if not a4 or a4.creatorType ~= "Group" then
            v2.userId = tostring(LocalPlayer.UserId)
        else
            v2.groupId = tostring(a4.creatorTargetId)
        end

        return v1.createImageAsset(a1, if not a3 then "image/png" else "image/bmp", v2)
    end)):andThen(function(a1) -- Line: 133; upvalues: getAssetUserAuthStore (upval)
        return getAssetUserAuthStore().pollUntilDone(a1)
    end)):andThen(function(a1) -- Line: 137; upvalues: Promise (upval), debug (upval)
        if typeof(a1) == "table" and a1.status == "timed_out" then
            return Promise.reject("Operation did not complete in time")
        end

        local operation = if a1.status ~= "done" then a1 else a1.operation
        local v1 = operation.response or operation

        debug.log(
            "info",
            "create_image_asset succeeded",
            {assetId = v1.assetId}
        )

        return {assetId = v1.assetId}
    end)
end