-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getPaymentPlatform
-- Decompile time: 3.97 ms

local Parent = script.Parent.Parent
local getPaymentFromPlatform = require(Parent.Utils.getPaymentFromPlatform)

require(Parent.Utils.getPaymentFromPlatformLegacy)

local getHasAmazonUserAgent = require(Parent.Utils.getHasAmazonUserAgent)
local getHasQuestUserAgent = require(Parent.Utils.getHasQuestUserAgent)
local GetFFlagEnableLuobuInGameUpsell = require(Parent.Flags.GetFFlagEnableLuobuInGameUpsell)

return function(a1)
    -- Line: 9
    -- upvalues: getHasAmazonUserAgent (val), GetFFlagEnableLuobuInGameUpsell (val), getHasQuestUserAgent (val)
    -- upvalues: getPaymentFromPlatform (val)
    return getPaymentFromPlatform(a1, GetFFlagEnableLuobuInGameUpsell(), getHasAmazonUserAgent(), (getHasQuestUserAgent()))
end