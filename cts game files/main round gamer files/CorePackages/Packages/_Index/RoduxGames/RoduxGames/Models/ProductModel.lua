-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Models.ProductModel
-- Decompile time: 1.32 ms

local Parent = (script:FindFirstAncestor("RoduxGames")).Parent
local t = require(Parent.t)
local u9 = {}

function u9.new(a1) -- Line: 13; upvalues: u9 (val)
    assert((u9.isValid(a1)))

    u9.__index = u9
    setmetatable(a1, u9)

    return a1
end

function u9.mock(a1) -- Line: 25; upvalues: u9 (val)
    local v1 = a1 or {}
    return (u9.new({
        productId = v1.productId or "productId",
        sellerId = v1.sellerId or "sellerId",
        price = v1.price or 666,
        isForSale = v1.isForSale or true,
    }))
end

function u9.format(a1) -- Line: 38; upvalues: u9 (val)
    return (u9.new({
        productId = tostring(a1.productId),
        sellerId = tostring(a1.sellerId),
        isForSale = a1.isForSale or false,
        price = a1.price or 0,
    }))
end

u9.isValid = t.strictInterface({
    productId = t.string,
    sellerId = t.string,
    price = t.number,
    isForSale = t.boolean,
})

return u9