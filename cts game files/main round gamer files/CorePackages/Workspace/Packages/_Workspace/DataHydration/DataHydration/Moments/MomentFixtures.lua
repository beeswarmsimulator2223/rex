-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.MomentFixtures
-- Decompile time: 6.45 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local MomentStatus = (require(Parent.MomentsTypes)).Enums.MomentStatus
local u11 = {
    {placeId = 185655149, universeId = 8357232245},
    {placeId = 920587237, universeId = 245662005},
    {placeId = 6516141723, universeId = 2440500276},
    {placeId = 4924922222, universeId = 1685831367},
}
local u16 = {
    9113446962,
    1062804083,
    10067664364,
    11045762650,
    3358829679,
    2649867028,
    7715672989,
    3617978804,
    10378728341,
    10790642201,
    2539415890,
}
local u28 = {
    5608386285,
    5608368298,
    5670824523,
    5608370112,
    5608330602,
    5608310319,
    5670809466,
    5608327482,
    5608304953,
    5608281849,
}
local u39 = {8508980527, 109251559, 78447821, 595029580, 394647606, 68073547, 3537138}
local u47 = {1848354536, 5410086218, 139180277700549, 139434270800490}
local u52 = {
    "first try, no way",
    "we actually cooked today",
    "had to clip this one",
    "caught it in 4k",
    "POV: the plan finally worked",
    "blink and you'll miss it",
    "best run i've had",
    "ok that was actually clean",
    "10/10 would run it back",
    "real ones were here",
    "the comeback nobody saw coming",
    "saving this forever",
    "certified moment fr",
    "me when it all comes together",
    "took way too many tries",
    "we move regardless",
    "outplayed and not sorry",
    "this one's going in the highlights",
    "trust the process they said",
    "peak gameplay right here",
}
local u73 = {
    "rbxasset://textures/ui/Moments/Reactions/thumbs-up-large.png",
    "rbxasset://textures/ui/Moments/Reactions/heart-large.png",
    "rbxasset://textures/ui/Moments/Reactions/laugh-joy-large.png",
    "rbxasset://textures/ui/Moments/Reactions/fire-large.png",
    "rbxasset://textures/ui/Moments/Reactions/crying-large.png",
    "rbxasset://textures/ui/Moments/Reactions/skull-large.png",
}

local function rngFor(a1) -- Line: 133; types: a1: number
    return Random.new(a1 * 2654435761 + 2026)
end

local function cycle(a1, a2) -- Line: 137; types: a1: table, a2: number
    return a1[(a2 - 1) % #a1 + 1]
end

local function makeMomentFeedItem(a1)
    -- Line: 143
    -- upvalues: u52 (val), u11 (val), u16 (val), u47 (val), u73 (val), u39 (val), u28 (val), MomentStatus (val)
    -- types: a1: number
    local v1 = Random.new(a1 * 2654435761 + 2026)
    local v2 = v1:NextNumber()
    local v3 = false

    if a1 > 1 then
        v3 = v2 < 0.28
    end

    local v4 = u52[v1:NextInteger(1, #u52)]
    local v5 = u11[v1:NextInteger(1, #u11)]
    local v6 = u16[v1:NextInteger(1, #u16)]
    local v7 = v1:NextNumber()
    local v8 = v1:NextInteger(0, 12)
    local v9 = if not (#u47 > 0) or not v3 and not (v7 < 0.45) then
        nil
    else
        {assetId = u47[(a1 - 1) % #u47 + 1], startTime = v8}
    local v10 = nil

    if (v1:NextNumber()) < 0.6 then
        v10 = {
            {
                rotation = 0,
                scale = 1,
                zIndex = 1,
                stickerURI = u73[(a1 - 1) % #u73 + 1],
                position = UDim2.fromScale(v1:NextNumber() * 0.6 + 0.2, v1:NextNumber() * 0.5 + 0.25),
                stickerSize = v1:NextInteger(50, 200),
            },
        }
    end

    local v11 = if not v3 then u28[(a1 - 1) % #u28 + 1] else u39[(a1 - 1) % #u39 + 1]

    return {
        kind = "moment",
        moment = {
            isModerated = false,
            assetId = v11,
            creatorId = v6,
            momentId = ("mock-moment-%*"):format(a1),
            status = MomentStatus.Public,
            metadata = {
                assetTotalDuration = 10,
                captureType = if not v3 then Enum.CaptureType.Video else Enum.CaptureType.Screenshot,
                description = v4,
                placeId = v5.placeId,
                universeId = v5.universeId,
                edits = {music = v9, stickerOverlays = v10},
            },
            recommendationMetadata = {
                configName = "MaximizeJoins",
                locationId = "Trending",
                feedItemId = ("mock-item-%*"):format(a1),
                tracingId = ("mock-trace-%*"):format(a1),
            },
        },
    }
end

return {
    makeMomentFeedItem = makeMomentFeedItem,
    buildMomentFeedItems = function(a1, a2) -- Line: 245; upvalues: makeMomentFeedItem (val); types: a1: number, a2: number
        local v1 = {}
        local v2 = a2 - 1

        for i = 0, v2 do
            table.insert(v1, (makeMomentFeedItem(a1 + i)))
        end

        return v1
    end,
}