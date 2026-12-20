-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.WebApi.Urls
-- Decompile time: 1.70 ms

local Parent = (script:FindFirstAncestor("Gifting")).Parent
local UrlBuilder_2 = require(Parent.UrlBuilder)
local UrlBuilder = UrlBuilder_2.UrlBuilder
local economy = UrlBuilder_2.UrlBase.new("economy")

return {
    canGift = function() -- Line: 14; upvalues: UrlBuilder (val), economy (val)
        return UrlBuilder.new({path = "gifting/v1/gifts/can-gift", base = economy})()
    end,
    findRecipients = function() -- Line: 21; upvalues: UrlBuilder (val), economy (val)
        return UrlBuilder.new({path = "gifting/v1/gifts/find-recipients", base = economy})()
    end,
    prepare = function() -- Line: 28; upvalues: UrlBuilder (val), economy (val)
        return UrlBuilder.new({path = "gifting/v1/gifts/prepare", base = economy})()
    end,
    purchase = function() -- Line: 35; upvalues: UrlBuilder (val), economy (val)
        return UrlBuilder.new({path = "gifting/v1/gifts/purchase", base = economy})()
    end,
    accept = function() -- Line: 42; upvalues: UrlBuilder (val), economy (val)
        return UrlBuilder.new({path = "gifting/v1/gifts/accept", base = economy})()
    end,
    reject = function() -- Line: 49; upvalues: UrlBuilder (val), economy (val)
        return UrlBuilder.new({path = "gifting/v1/gifts/reject", base = economy})()
    end,
    pending = function(a1, a2) -- Line: 56; upvalues: UrlBuilder (val), economy (val); types: a1: number?, a2: string?
        return UrlBuilder.new({
            path = "gifting/v1/gifts/pending",
            base = economy,
            query = {
                {name = "limit", value = "{limit}", optional = true},
                {name = "cursor", value = "{cursor}", optional = true},
            },
        })({limit = if a1 == nil then nil else tostring(a1), cursor = a2})
    end,
    receiverPreview = function(a1) -- Line: 70; upvalues: UrlBuilder (val), economy (val); types: a1: string
        return UrlBuilder.new({path = "gifting/v1/gifts/{giftId}/receiver-preview", base = economy})({giftId = a1})
    end,
}