-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Mocks.MockMultiGetProductInfo
-- Decompile time: 12.34 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)

require(InExperienceShop.Types)
require(InExperienceShop.Api.multiGetProductInfo)

local u16 = {
    {
        id = "101",
        name = "product1",
        thumbnail = "rbxassetid://6789",
        price = 1,
        userBasePriceInRobux = 2,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "test",
        updated = "2026-02-09T22:14:44.486Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "102",
        name = "product2",
        displayName = "Product Two",
        thumbnail = "rbxassetid://6789",
        price = 1,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "This is the description",
        updated = "2026-02-09T22:25:41.802Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "103",
        name = "Dev2's` <3 Test",
        displayName = "Dev2's Love Test",
        thumbnail = "rbxassetid://6789",
        price = 1,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-02-18T00:17:01.48Z",
        creator = {name = "MockCreator2", hasVerifiedBadge = false},
    },
    {
        id = "104",
        name = "Very Long Product1",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Test",
        updated = "2026-04-21T04:37:16.988Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "105",
        name = "Prod3",
        thumbnail = "rbxassetid://6789",
        price = 1,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-04-21T04:29:53.708Z",
        creator = {name = "MockCreator3", hasVerifiedBadge = false},
    },
    {
        id = "106",
        name = "Prod5",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "",
        updated = "2026-04-21T04:36:12.611Z",
        creator = {name = "MockCreator44", hasVerifiedBadge = false},
    },
    {
        id = "107",
        name = "Prod7",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Really long description that spans more than one line but could span multiple lines.",
        updated = "2026-04-21T04:36:37.726Z",
        creator = {name = "MockCreator5", hasVerifiedBadge = false},
    },
    {
        id = "108",
        name = "Prod8",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Test &nbsp; Description with special characters <>#$%^&*()_+-=[]{}|\\:;\"'<>,.?/~`!",
        updated = "2026-04-21T04:37:03.186Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "109",
        name = "Prod9",
        thumbnail = "rbxassetid://6789",
        price = 5,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-04-21T04:36:50.442Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "110",
        name = "Prod11",
        thumbnail = "rbxassetid://6789",
        price = 100,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-04-25T00:01:47.859Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "111",
        name = "Tire replacement (HARD)",
        displayName = "Hard Tire Replacement",
        thumbnail = "rbxassetid://6789",
        price = 45,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "",
        updated = "2025-12-15T22:53:13.711Z",
        creator = {name = "MockCreator2", hasVerifiedBadge = false},
    },
    {
        id = "112",
        name = "Tire replacement (SOFT)",
        thumbnail = "rbxassetid://6789",
        price = 45,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Replace your car tires to SOFT",
        updated = "2025-12-15T22:44:39.501Z",
        creator = {name = "MockCreator3", hasVerifiedBadge = false},
    },
    {
        id = "113",
        name = "Steering boost",
        thumbnail = "rbxassetid://6789",
        price = 135,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "More responsive steering",
        updated = "2025-12-15T23:01:33.255Z",
        creator = {name = "MockCreator4", hasVerifiedBadge = false},
    },
    {
        id = "114",
        name = "Breaking boost",
        thumbnail = "rbxassetid://6789",
        price = 90,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Faster breaking",
        updated = "2025-12-15T23:00:34.873Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "115",
        name = "Emoji Happy",
        displayName = "😊 Happy Emoji",
        thumbnail = "rbxassetid://6789",
        price = 10,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Dev product with happy emoji",
        updated = "2026-05-11T18:35:49.447Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
    {
        id = "116",
        name = "Nitro",
        thumbnail = "rbxassetid://6789",
        price = 68,
        isOwned = false,
        itemType = "Product",
        universeId = "12345",
        description = "Single-use very fast acceleration",
        updated = "2025-12-15T23:02:44.396Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
}
local u49 = {
    {
        id = "201",
        name = "pass5",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-04-21T04:39:24.953Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "202",
        name = "pass5",
        thumbnail = "rbxassetid://6789",
        price = 4,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-04-21T04:39:59.813Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "203",
        name = "Thanks's` <3",
        displayName = "Thanks ❤️",
        thumbnail = "rbxassetid://6789",
        price = 1,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Test Description...",
        updated = "2026-02-18T00:09:23.903Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "204",
        name = "Thanks’s <3 :heart::victory_hand:t2:",
        thumbnail = "rbxassetid://6789",
        price = 1,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Test",
        updated = "2026-02-18T00:05:06.047Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "205",
        name = "pass1",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "test",
        updated = "2026-04-21T04:38:16.87Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "206",
        name = "bear animal pass",
        thumbnail = "rbxassetid://6789",
        price = 7,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Bear animal pass description",
        updated = "2026-05-11T20:11:28.05Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "207",
        name = "Pass Coke",
        thumbnail = "rbxassetid://6789",
        price = 8,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "#########",
        updated = "2026-05-11T20:10:42.79Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "3456",
        name = "Smiley pass",
        thumbnail = "rbxassetid://6789",
        price = 2,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "root pass for other passes",
        updated = "2026-05-11T19:33:39.1Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "208",
        name = "Blue pass neutral",
        thumbnail = "rbxassetid://6789",
        price = 5,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Get this pass with blue power",
        updated = "2026-05-11T19:40:01.477Z",
        creator = {name = "MockCreatorK", hasVerifiedBadge = false},
    },
    {
        id = "4242",
        name = "Bonus Game Pass",
        thumbnail = "rbxassetid://6789",
        price = 99,
        isOwned = false,
        itemType = "GamePass",
        universeId = "12345",
        description = "Bonus item for Robux packages",
        updated = "2026-05-20T12:00:00.000Z",
        creator = {name = "MockCreator", hasVerifiedBadge = false},
    },
}
local u72 = (function() -- Line: 443; upvalues: u16 (val), u49 (val)
    local v1 = {}

    for i, v in ipairs(u16) do
        v1["Product:" .. v.id] = v
    end

    for i2, i3 in ipairs(u49) do
        v1["GamePass:" .. i3.id] = i3
    end

    return v1
end)()

local function parseIconImageAssetId(a1) -- Line: 457; types: a1: string?
    if not a1 then
        return 0
    end

    return tonumber((string.match(a1, "rbxassetid://(%d+)"))) or 0
end

local function shopItemToProductInfo(a1) -- Line: 465
    local v1 = tonumber(a1.id) or 0
    local creator = a1.creator or {name = "", hasVerifiedBadge = false}
    local v2 = {
        IsForSale = true,
        Name = a1.name,
        DisplayName = a1.displayName,
        Description = a1.description or "",
        PriceInRobux = a1.price or 0,
        UserBasePriceInRobux = a1.userBasePriceInRobux,
        ProductId = v1,
        AssetId = v1,
        Updated = a1.updated,
    }
    local thumbnail = a1.thumbnail
    v2.IconImageAssetId = thumbnail and tonumber((string.match(thumbnail, "rbxassetid://(%d+)")))
        or 0
    v2.Creator = {Name = creator.name, HasVerifiedBadge = creator.hasVerifiedBadge}

    return v2
end

local function resolveRequest(a1) -- Line: 487; upvalues: u72 (val), shopItemToProductInfo (val)
    local v1 = u72[a1.infoType.Name .. ":" .. tostring(a1.id)]

    if v1 == nil then
        return {
            ok = false,
            request = a1,
            err = string.format("Mock product info not found for %s id %s", a1.infoType.Name, (tostring(a1.id))),
        }
    end

    return {ok = true, request = a1, value = shopItemToProductInfo(v1)}
end

local function resolveStreamDelaySeconds(a1) -- Line: 509; types: a1: number?
    if a1 == nil then
        return math.random() * 0.5
    end

    if a1 == 0 then
        return 0
    end

    return math.random() * a1
end

return {
    MOCK_PRODUCT_ITEMS_FOR_TESTING = u16,
    MOCK_GAMEPASS_ITEMS_FOR_TESTING = u49,
    multiGetProductInfo = function(a1, a2) -- Line: 531; upvalues: Promise (val), resolveRequest (val); types: a1: table, a2: number?
        return (Promise.delay(if a2 == nil then 0.5 else a2)):andThen(function()
            -- Line: 536
            -- upvalues: a1 (val), resolveRequest (upval)
            local v1 = table.create(#a1)

            for i, v in ipairs(a1) do
                v1[i] = (resolveRequest(v))
            end

            return v1
        end)
    end,
    streamMultiGetProductInfo = function(a1, a2, a3)
        -- Line: 552
        -- upvalues: Promise (val), resolveRequest (val)
        -- types: a1: table, a2: table, a3: number?
        local u3 = #a1

        if u3 == 0 then
            return Promise.resolve({})
        end

        local u10 = table.create(u3)
        local u11 = 0

        return (Promise.new(function(a1_2)
            -- Line: 565
            -- upvalues: a1 (val), Promise (upval), a3 (val), resolveRequest (upval), u10 (val), a2 (val), u11 (ref)
            -- upvalues: u3 (val)
            local delay

            for i, v in ipairs(a1) do
                delay = Promise.delay
                ;(delay(if a3 == nil then math.random() * 0.5 else if a3 ~= 0 then math.random() * a3 else 0)):andThen(function()
                    -- Line: 567
                    -- upvalues: resolveRequest (upval), v (val), u10 (upval), i (val), a2 (upval), u11 (upval)
                    -- upvalues: u3 (upval), a1_2 (val)
                    local v1 = resolveRequest(v)
                    u10[i] = v1

                    a2.onResult(v1)

                    u11 = u11 + 1

                    if u11 == u3 then
                        a1_2(u10)
                    end
                end)
            end
        end))
    end,
}