-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Mocks.MockShopData
-- Decompile time: 10.76 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local Promise = require(Parent.Promise)
local Constants = require(InExperienceShop.Constants)

require(InExperienceShop.Types)

local u15 = {
    {
        id = "101",
        name = "product1",
        thumbnail = "rbxassetid://6789",
        price = 1,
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
}
local u36 = {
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
}
local v1 = {
    {
        id = "229",
        productId = 229,
        mobileProductId = "com.roblox.client.robux40",
        robuxAmount = 40,
        currencyAmountStr = "$0.49",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "613",
        productId = 613,
        mobileProductId = "com.roblox.robloxmobile.premium80robux",
        robuxAmount = 80,
        currencyAmountStr = "$0.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "470",
        productId = 470,
        mobileProductId = "com.roblox.robloxmobile.premium400robux",
        robuxAmount = 400,
        currencyAmountStr = "$4.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "471",
        productId = 471,
        mobileProductId = "com.roblox.robloxmobile.premium800robux",
        robuxAmount = 800,
        currencyAmountStr = "$9.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "472",
        productId = 472,
        mobileProductId = "com.roblox.robloxmobile.premium1700robux",
        robuxAmount = 1700,
        currencyAmountStr = "$19.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "473",
        productId = 473,
        mobileProductId = "com.roblox.robloxmobile.premium4500robux",
        robuxAmount = 4500,
        currencyAmountStr = "$49.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "474",
        productId = 474,
        mobileProductId = "com.roblox.robloxmobile.premium10000robux",
        robuxAmount = 10000,
        currencyAmountStr = "$99.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
    {
        id = "21",
        productId = 21,
        mobileProductId = "com.roblox.client.robux22500",
        robuxAmount = 22500,
        currencyAmountStr = "$199.99",
        robuxImage = Constants.ROBUX_PACKAGE_IMAGE,
    },
}

local function pickRandomItems() -- Line: 345; upvalues: u15 (val), u36 (val)
    local v1, v2, v3
    local v4 = table.create(#u15 + #u36)

    table.move(u15, 1, #u15, 1, v4)
    table.move(u36, 1, #u36, #u15 + 1, v4)

    for i = #v4, 2, -1 do
        v1 = math.random(1, i)
        v2 = v4[v1]
        v3 = v4[i]
        v4[i] = v2
        v4[v1] = v3
    end

    local v5 = math.min(math.random(8, 10), #v4)
    local v6 = table.create(v5)

    for j = 1, v5 do
        v6[j] = v4[j]
    end

    return v6
end

local u65 = {}
local v2 = {
    name = "Top picks",
    stableCategoryId = "Top picks",
    categoryGroup = "Featured",
    items = pickRandomItems(),
    categoryType = Constants.TOP_PICKS_CATEGORY_TYPE,
}
local v3 = {name = "Coins", items = pickRandomItems()}
local v4 = {name = "Boosts", items = pickRandomItems()}
local v5 = {name = "Upgrades", items = pickRandomItems()}
local v6 = {name = "Cosmetics", items = pickRandomItems()}
local v7 = {name = "Gear", items = pickRandomItems()}
u65[1] = {name = "Home"}
u65[2] = v2
u65[3] = {name = "Robux", bonusJwt = "mock-bonus-jwt", robuxPackages = v1}
u65[4] = v3
u65[5] = v4
u65[6] = v5
u65[7] = v6
u65[8] = v7

local function buildShopData() -- Line: 384; upvalues: u65 (val)
    local items, v1, v2, v3
    local v4 = table.create(#u65)
    local v5 = {}

    for i, v in ipairs(u65) do
        v2 = tostring(i)
        v3 = {id = v2, name = v.name}
        v4[i] = v3

        if v.name ~= "Home" then
            v1 = {id = v2, name = v.name}
            items = v.items or {}
            v1.items = items
            v1.robuxPackages = v.robuxPackages
            v1.bonusJwt = v.bonusJwt
            v1.categoryType = v.categoryType
            v1.stableCategoryId = v.stableCategoryId
            v1.categoryGroup = v.categoryGroup

            table.insert(v5, v1)
        end
    end

    return {categories = v4, sections = v5}
end

return {
    MOCK_PRODUCT_ITEMS = u15,
    MOCK_GAMEPASS_ITEMS = u36,
    buildShopItems = function() -- Line: 416; upvalues: u65 (val)
        local items, v1, v2
        local v3 = {}

        for i, v in ipairs(u65) do
            if v.name ~= "Home" and v.name ~= "Robux" then
                items = v.items or {}
                v2 = table.create(#items)

                for i2, i3 in ipairs(items) do
                    v1 = {id = i2, type = i3.itemType}
                    v2[i2] = v1
                end

                table.insert(
                    v3,
                    {id = #v3 + 1, name = v.name, items = v2}
                )
            end
        end

        return {categories = v3}
    end,
    getShopData = function(a1) -- Line: 453; upvalues: Promise (val), buildShopData (val); types: a1: number?
        return (Promise.delay(if a1 == nil then 0.5 else a1)):andThen(function()
            -- Line: 455
            -- upvalues: buildShopData (upval)
            return (buildShopData())
        end)
    end,
}