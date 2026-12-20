-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Common.AvatarModelPrefetch
-- Decompile time: 7.17 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local Promise = require(Parent.Promise)
local StandInAvatar = require(EditProfileBackground.Common.StandInAvatar)
local getCharacterAppearanceInfoAsync = require(EditProfileBackground.Common.getCharacterAppearanceInfoAsync)
local FFlagProfileAvatarSeamlessLoad = require(Parent.SharedFlags).FFlagProfileAvatarSeamlessLoad
local FFlagProfileAvatarStandInBodyShape = require(Parent.SharedFlags).FFlagProfileAvatarStandInBodyShape
local Players = game:GetService("Players")
local ContentProvider = if not FFlagProfileAvatarSeamlessLoad then nil else game:GetService("ContentProvider")
local u36 = {}
local u37 = {}
local u38 = 0

local function evictExpiredAndOldest(a1) -- Line: 33; upvalues: u37 (val); types: a1: number
    local v1 = 0
    local v2 = nil
    local sequence = (1 / 0)

    for i, j in u37 do
        if not (120 < a1 - j.createdAt) then
            v1 = v1 + 1

            if j.sequence < sequence then
                sequence = j.sequence
                v2 = i
            end
        else
            u37[i] = nil
        end
    end

    if v1 >= 8 and v2 ~= nil then
        u37[v2] = nil
    end
end

local function createModelPromise(a1) -- Line: 53; upvalues: Promise (val), Players (val); types: a1: number
    return Promise.new(function(a1_2, a2) -- Line: 54; upvalues: Players (upval), a1 (val)
        local success, err = pcall(function() -- Line: 55; upvalues: Players (upval), a1 (upval)
            return Players:CreateHumanoidModelFromUserIdAsync(a1)
        end)

        if success and err then
            a1_2(err)
            return
        end

        a2("CharacterModelCreationFailed")
    end)
end

local function createAppearancePromise(a1)
    -- Line: 66
    -- upvalues: Promise (val), getCharacterAppearanceInfoAsync (val)
    -- types: a1: number
    return Promise.new(function(a1_2)
        -- Line: 67
        -- upvalues: getCharacterAppearanceInfoAsync (upval), a1 (val)
        -- types: a1_2: function
        local success, err = pcall(getCharacterAppearanceInfoAsync, a1)
        a1_2(if not success then nil else err)
    end)
end

local u45 = {}

local function startAppearance(a1, a2)
    -- Line: 76
    -- upvalues: Promise (val), getCharacterAppearanceInfoAsync (val), StandInAvatar (val)
    -- types: a1: table, a2: number
    local u5 = Promise.new(function(a1)
        -- Line: 67
        -- upvalues: getCharacterAppearanceInfoAsync (upval), a2 (val)
        -- types: a1: function
        local success, err = pcall(getCharacterAppearanceInfoAsync, a2)
        a1(if not success then nil else err)
    end)
    a1.appearance = u5
    a1.bodyShape = (u5:andThen(function(a1) -- Line: 80; upvalues: StandInAvatar (upval)
        if a1 then
            return (StandInAvatar.fromAppearance(a1))
        end

        return nil
    end)):catch(function() -- Line: 83
        return nil
    end)

    u5:andThen(function(a1_2) -- Line: 87; upvalues: a1 (val), u5 (val)
        if a1_2 == nil and a1.appearance == u5 then
            a1.appearance = nil
            a1.bodyShape = nil
        end
    end)

    return u5
end

local function getOrCreateEntry(a1)
    -- Line: 99
    -- upvalues: u37 (val), evictExpiredAndOldest (val), StandInAvatar (val), Promise (val), Players (val), u38 (ref)
    -- upvalues: FFlagProfileAvatarStandInBodyShape (val), startAppearance (val), ContentProvider (val)
    -- types: a1: number
    local v1 = os.clock()
    local v2 = u37[a1]

    if v2 and v1 - v2.createdAt <= 120 then
        return v2, nil
    end

    evictExpiredAndOldest(v1)
    StandInAvatar.prefetch()

    local v3 = Promise.new(function(a1_2, a2) -- Line: 54; upvalues: Players (upval), a1 (val)
        local success, err = pcall(function() -- Line: 55; upvalues: Players (upval), a1 (upval)
            return Players:CreateHumanoidModelFromUserIdAsync(a1)
        end)

        if success and err then
            a1_2(err)
            return
        end

        a2("CharacterModelCreationFailed")
    end)
    u38 = u38 + 1
    local u24 = {promise = v3, createdAt = v1, sequence = u38}
    local v4 = if not FFlagProfileAvatarStandInBodyShape then nil else startAppearance(u24, a1)
    u37[a1] = u24

    task.delay(
        120,
        function() -- Line: 113; upvalues: u37 (upval), a1 (val), u24 (val)
            if u37[a1] == u24 then
                u37[a1] = nil
            end
        end
    )

    ;(v3:andThen(function(a1) -- Line: 119; upvalues: ContentProvider (upval); types: a1: userdata
        task.spawn(
            pcall,
            ContentProvider.PreloadAsync,
            ContentProvider,
            {a1}
        )
    end)):catch(function() -- Line: 122; upvalues: u37 (upval), a1 (val), u24 (val)
        if u37[a1] == u24 then
            u37[a1] = nil
        end
    end)

    return u24, v4
end

function u45.prefetch(a1)
    -- Line: 130
    -- upvalues: FFlagProfileAvatarSeamlessLoad (val), getOrCreateEntry (val), u36 (val), Promise (val), Players (val)
    -- types: a1: number
    if FFlagProfileAvatarSeamlessLoad then
        getOrCreateEntry(a1)
        return
    end

    if u36[a1] then
        return
    end

    u36[a1] = (Promise.new(function(a1_2, a2) -- Line: 139; upvalues: Players (upval), a1 (val)
        local success, err = pcall(function() -- Line: 140; upvalues: Players (upval), a1 (upval)
            return Players:CreateHumanoidModelFromUserIdAsync(a1)
        end)

        if success and err then
            a1_2(err)
            return
        end

        a2("CharacterModelCreationFailed")
    end))
end

function u45.get(a1)
    -- Line: 151
    -- upvalues: FFlagProfileAvatarSeamlessLoad (val), getOrCreateEntry (val), u36 (val), u45 (val)
    -- types: a1: number
    if FFlagProfileAvatarSeamlessLoad then
        return getOrCreateEntry(a1).promise
    end

    if u36[a1] then
        return u36[a1]
    end

    u45.prefetch(a1)

    return u36[a1]
end

function u45.getAppearanceInfo(a1)
    -- Line: 166
    -- upvalues: getOrCreateEntry (val), startAppearance (val)
    -- types: a1: number
    local v1, v2 = getOrCreateEntry(a1)
    return v2 or v1.appearance or startAppearance(v1, a1)
end

function u45.getBodyShapeStandIn(a1)
    -- Line: 171
    -- upvalues: getOrCreateEntry (val), Promise (val)
    -- types: a1: number
    return getOrCreateEntry(a1).bodyShape or Promise.resolve(nil)
end

function u45.clear(a1)
    -- Line: 176
    -- upvalues: FFlagProfileAvatarSeamlessLoad (val), u37 (val), u36 (val)
    -- types: a1: number
    if FFlagProfileAvatarSeamlessLoad then
        u37[a1] = nil
        return
    end

    u36[a1] = nil
end

return u45