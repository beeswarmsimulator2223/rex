-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.decodeInlineMomentScene
-- Decompile time: 5.40 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Moments.Components.Feed.FeedTypes)

local decodeMomentSceneProto = require(script.Parent.decodeMomentSceneProto)

local function defaultDeserializeInstancesAsync(a1) -- Line: 17; types: a1: buffer
    return (game:GetService("SerializationService")):DeserializeInstancesAsync(a1)
end

local function defaultBase64Decode(a1) -- Line: 23; types: a1: buffer
    return (game:GetService("EncodingService")):Base64Decode(a1)
end

local function defaultDecodeMomentScene(a1) -- Line: 27; upvalues: decodeMomentSceneProto (val); types: a1: buffer
    return decodeMomentSceneProto(a1)
end

local function defaultDestroyInstance(a1) -- Line: 33; types: a1: userdata
    a1:Destroy()
end

local function destroyRoots(a1, a2) -- Line: 37; types: a1: table, a2: function
    for i, j in a1 do
        pcall(function() -- Line: 39; upvalues: a2 (val), j (val)
            a2(j)
        end)
    end
end

local function findRecipeValue(a1) -- Line: 45; types: a1: table
    local MomentScene, MomentSceneData
    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        MomentScene = if j.Name ~= "MomentScene" then j:FindFirstChild("MomentScene", true) else j

        if MomentScene ~= nil then
            MomentSceneData = MomentScene:FindFirstChild("MomentSceneData")

            if MomentSceneData ~= nil and MomentSceneData:IsA("StringValue") then
                return MomentSceneData
            end
        end
    end

    return nil
end

local function optionalPositiveNumber(a1) -- Line: 58
    if typeof(a1) == "number" and a1 > 0 then
        return a1
    end

    return nil
end

local function parseMomentScenesAsset(a1, a2) -- Line: 63; upvalues: Parent (val); types: a1: table, a2: number
    local outfitId, v1, v2, v3
    local parseSceneAsset = require(Parent.MomentScenes).parseSceneAsset

    for i, j in a1 do
        v2 = parseSceneAsset(j)

        if v2.type == nil and next(v2.args) == nil then
            continue
        end

        v3 = v2.type or "AvatarMoment"

        if v3 ~= "AvatarMoment" then
            error((("Inline MomentScene type %* is not AvatarMoment"):format(v3)))
        end

        outfitId = v2.args.outfitId

        if (if typeof(outfitId) ~= "number" then nil else if not (outfitId > 0) then nil else outfitId)
            == nil then
            error("Inline MomentScene has no valid outfit id")
        end

        if v1 ~= a2 then
            error((("MomentScene outfit %* does not match Post annotation %*"):format(v1, a2)))
        end

        return {type = "AvatarMoment", args = v2.args}
    end

    error("Inline MomentScene RBXM has neither MomentScene/MomentSceneData nor a MomentScenes Type/Args folder")
end

local function optionalUtf8String(a1) -- Line: 90
    local v1

    if (if typeof(a1) ~= "buffer" then
        if typeof(a1) ~= "string" then "" else a1
    else
        buffer.tostring(a1))
        == "" then
        return nil
    end

    if utf8.len(v1) == nil then
        error("MomentScene emote_name is not valid UTF-8")
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 104
    -- upvalues: defaultDeserializeInstancesAsync (val), defaultBase64Decode (val), defaultDecodeMomentScene (val)
    -- upvalues: defaultDestroyInstance (val), findRecipeValue (val), parseMomentScenesAsset (val)
    -- upvalues: optionalUtf8String (val), destroyRoots (val)
    -- types: a1: buffer, a2: number, a3: table?
    if buffer.len(a1) == 0 then
        error("Inline MomentScene RBXM is empty")
    end

    if a2 <= 0 then
        error("Avatar annotation has no valid outfit id")
    end

    local v1 = a3 or {}
    local deserializeInstancesAsync = v1.deserializeInstancesAsync

    if not deserializeInstancesAsync then
        deserializeInstancesAsync = defaultDeserializeInstancesAsync
    end

    local base64Decode = v1.base64Decode

    if not base64Decode then
        base64Decode = defaultBase64Decode
    end

    local decodeMomentScene = v1.decodeMomentScene

    if not decodeMomentScene then
        decodeMomentScene = defaultDecodeMomentScene
    end

    local destroyInstance = v1.destroyInstance or defaultDestroyInstance
    local u30 = {}
    local success, err = pcall(function()
        -- Line: 121
        -- upvalues: u30 (ref), deserializeInstancesAsync (val), a1 (val), findRecipeValue (upval)
        -- upvalues: parseMomentScenesAsset (upval), a2 (val), base64Decode (val), decodeMomentScene (val)
        -- upvalues: optionalUtf8String (upval)
        local v1
        u30 = deserializeInstancesAsync(a1)
        local v2 = findRecipeValue(u30)

        if v2 == nil then
            return parseMomentScenesAsset(u30, a2)
        end

        local Value = v2.Value

        if Value == "" then
            error("MomentSceneData is empty")
        end

        local v3 = decodeMomentScene((base64Decode(buffer.fromstring(Value))))
        local outfit_id = v3.outfit_id

        if (if typeof(outfit_id) ~= "number" then nil else if not (outfit_id > 0) then nil else outfit_id)
            == nil then
            error("MomentScene recipe has no valid outfit id")
        end

        if v1 ~= a2 then
            error((("MomentScene outfit %* does not match Post annotation %*"):format(v1, a2)))
        end

        local v4 = {type = "AvatarMoment"}
        local v5 = {outfitId = v1}
        local emote_asset_id = v3.emote_asset_id
        v5.emoteId = if typeof(emote_asset_id) ~= "number" then
            nil
        else
            if not (emote_asset_id > 0) then nil else emote_asset_id
        local background_asset_id = v3.background_asset_id
        v5.backgroundAssetId = if typeof(background_asset_id) ~= "number" then
            nil
        else
            if not (background_asset_id > 0) then nil else background_asset_id
        v5.emote = optionalUtf8String(v3.emote_name)
        v4.args = v5

        return v4
    end)

    destroyRoots(u30, destroyInstance)

    if not success then
        error(err)
    end

    return err
end