-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.ParseContentIds
-- Decompile time: 12.56 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local getFFlagUGCValidateVersionedContentIds = require(Parent.flags.getFFlagUGCValidateVersionedContentIds)
local u14 = {}

local function getRbxAssetId(a1) -- Line: 19
    return (string.match(a1, "^rbxassetid://(%d+)$"))
end

local function getAssetUrlId(a1) -- Line: 25
    local v1 = string.match(a1, "^https?://www%.(.+)") or string.match(a1, "^https?://(.+)")

    if not v1 then
        return nil
    end

    v1 = string.match(v1, "^sitetest%d%.robloxlabs(.+)") or string.match(v1, "^roblox(.+)")

    if not v1 then
        return nil
    end

    return (string.match(v1, "^%.com//?asset/%?id=(%d+)$"))
end

local function getAssetDeliveryAssetUrlId(a1) -- Line: 40
    local v1 = string.match(a1, "^https?://assetdelivery%.(.+)")

    if not v1 then
        return nil
    end

    v1 = string.match(v1, "^sitetest%d%.robloxlabs(.+)") or string.match(v1, "^roblox(.+)")

    if not v1 then
        return nil
    end

    return (string.match(v1, "^%.com/v1/asset/%?id=(%d+)$"))
end

local function splitVersionPin(a1) -- Line: 57; types: a1: string
    local v1, v2, v3 = string.match(a1, "^(.*)&(%a+)=(%d+)$")

    if v1 ~= nil and string.lower(v2) == "version" and not (#v3 > 10) then
        local v4 = tonumber(v3)

        if v4 ~= nil and not (v4 < 1) then
            return v1, v4
        end

        return a1, nil
    end

    return a1, nil
end

local function tryParseVersionedContentId(a1)
    -- Line: 72
    -- upvalues: getAssetUrlId (val), getAssetDeliveryAssetUrlId (val)
    -- types: a1: string
    local v1, v2
    local v3, v4, v5 = string.match(a1, "^(.*)&(%a+)=(%d+)$")

    if v3 == nil or string.lower(v4) ~= "version" then
        v1 = a1
        v2 = nil
    elseif not (#v5 > 10) then
        local v6 = tonumber(v5)

        if v6 == nil then
            v1 = a1
            v2 = nil
        elseif not (v6 < 1) then
            v1 = v3
            v2 = v6
        else
            v1 = a1
            v2 = nil
        end
    else
        v1 = a1
        v2 = nil
    end

    v3 = string.match(v1, "^%d+$")

    if v3 ~= nil and v2 ~= nil then
        return nil, nil
    end

    v3 = v3
        or string.match(v1, "^rbxassetid://(%d+)$")
            or getAssetUrlId(v1) or getAssetDeliveryAssetUrlId(v1)

    if v3 == nil then
        return nil, nil
    end

    return (string.gsub(v3, "^0+(%d)", "%1")), v2
end

local function tryGetAssetIdFromContentIdInternal(a1)
    -- Line: 88
    -- upvalues: getFFlagUGCValidateVersionedContentIds (val), tryParseVersionedContentId (val), getAssetUrlId (val)
    -- upvalues: getAssetDeliveryAssetUrlId (val)
    if getFFlagUGCValidateVersionedContentIds() then
        return (tryParseVersionedContentId(a1))
    end

    local v1 = tonumber(a1)

    if v1 ~= nil then
        return v1
    end

    v1 = string.match(a1, "^rbxassetid://(%d+)$")

    if v1 ~= nil then
        return v1
    end

    v1 = getAssetUrlId(a1)

    if v1 ~= nil then
        return v1
    end

    v1 = getAssetDeliveryAssetUrlId(a1)

    if v1 ~= nil then
        return v1
    end

    return nil
end

local function hasInExpCreatedEditableInstance(a1, a2, a3) -- Line: 116
    if not a3 or not a3.allowEditableInstances then
        return false
    end

    local v1 = a3.editableImages[a1]

    if v1 and v1[a2] and v1[a2].instance then
        return true
    end

    local v2 = a3.editableMeshes[a1]

    if v2 and v2[a2] and v2[a2].instance then
        return true
    end

    return false
end

local function parseContentId(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 146
    -- upvalues: tryGetAssetIdFromContentIdInternal (val)
    local v1
    local v2 = a4[a5]

    if v2 ~= "" then
        v1 = tryGetAssetIdFromContentIdInternal(v2)

        if v1 == nil then
            return false,
                {
                    (string.format("Could not parse ContentId %s in %s.%s. Please make sure you are using a valid URL with a valid ID.", v2, a4:GetFullName(), a5)),
                }
        end

        if a2[v1] == nil then
            a2[v1] = {fieldName = a5, instance = a4}
            table.insert(a1, v1)
        end

        if a3 then
            table.insert(
                a3,
                {fieldName = a5, instance = a4, id = v1}
            )
        end

        return true
    end

    if not a7 then
        v1 = false
    elseif a7.allowEditableInstances then
        local v3 = a7.editableImages[a4]

        if not v3 or not v3[a5] or not v3[a5].instance then
            local v4 = a7.editableMeshes[a4]
            v1 = if not v4 then
                false
            else
                if not v4[a5] then false else not not v4[a5].instance
        else
            v1 = true
        end
    else
        v1 = false
    end

    if v1 then
        if a3 then
            table.insert(
                a3,
                {fieldName = a5, instance = a4}
            )
        end

        return true
    end

    if a6 then
        return false, {(string.format("%s.%s cannot be empty", a4:GetFullName(), a5))}
    end

    return true
end

local function parseWithErrorCheckInternal(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 191
    -- upvalues: Constants (val), FailureReasonsAccumulator (val), parseContentId (val)
    local v1, v2, v3
    local v4 = a5 or Constants.CONTENT_ID_FIELDS
    local v5 = FailureReasonsAccumulator.new()
    local Descendants = a4:GetDescendants()

    table.insert(Descendants, a4)

    local v6, v7, v8, v9, v10 = a6, a1, a2, a3, a7

    for k, v in pairs(Descendants) do
        v1 = v4[v.ClassName]

        if v1 then
            v2 = v6 and v6[v.ClassName]

            for i, i2 in ipairs(v1) do
                v3 = v2 and v2[i2]
                v5:updateReasons((parseContentId(v7, v8, v9, v, i2, v3, v10)))
            end
        end
    end

    return v5:getFinalResults()
end

function u14.tryGetAssetIdFromContentId(a1)
    -- Line: 230
    -- upvalues: tryGetAssetIdFromContentIdInternal (val)
    -- types: a1: string
    return (tryGetAssetIdFromContentIdInternal(a1))
end

function u14.tryParseContentId(a1)
    -- Line: 236
    -- upvalues: getFFlagUGCValidateVersionedContentIds (val), tryParseVersionedContentId (val)
    -- upvalues: tryGetAssetIdFromContentIdInternal (val)
    -- types: a1: string
    if getFFlagUGCValidateVersionedContentIds() then
        return tryParseVersionedContentId(a1)
    end

    return (tryGetAssetIdFromContentIdInternal(a1)), nil
end

function u14.getReferenceKey(a1, a2) -- Line: 244; types: a1: string, a2: number?
    if a2 == nil then
        return a1
    end

    return string.format("%s&version=%d", a1, a2)
end

function u14.toAssetUri(a1, a2) -- Line: 252; upvalues: u14 (val); types: a1: string, a2: number?
    return "rbxassetid://" .. u14.getReferenceKey(a1, a2)
end

function u14.getDistinctReferences(a1) -- Line: 257; upvalues: u14 (val)
    local v1
    local v2 = {}
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        for k, n in j do
            v1 = u14.getReferenceKey(i, n.version)

            if not v3[v1] then
                v3[v1] = true
                table.insert(
                    v2,
                    {
                        key = v1,
                        uri = u14.toAssetUri(i, n.version),
                        assetId = i,
                        entry = n,
                    }
                )
            end
        end
    end

    return v2
end

function u14.parseWithErrorCheck(a1, a2, a3, a4, a5, a6) -- Line: 280; upvalues: parseWithErrorCheckInternal (val)
    return parseWithErrorCheckInternal(a1, a2, nil, a3, a4, a5, a6)
end

function u14.parse(a1, a2, a3) -- Line: 299; upvalues: parseWithErrorCheckInternal (val)
    local v1 = {}
    assert(
        (parseWithErrorCheckInternal(
            {},
            {},
            v1,
            a1,
            a2,
            nil,
            a3
        ))
    )

    return v1
end

return u14