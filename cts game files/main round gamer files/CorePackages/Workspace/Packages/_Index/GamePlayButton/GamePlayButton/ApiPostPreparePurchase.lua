-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.ApiPostPreparePurchase
-- Decompile time: 3.17 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local HttpService = game:GetService("HttpService")
local Parent = GamePlayButton.Parent
local ApiFetchGameDetails = require(Parent.GameDetailRodux).GameDetails.ApiFetchGameDetails
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local PerformFetch = require(Parent.Http).PerformFetch
local Promise = require(Parent.Promise)
local FiatPaidAccessPostPreparePurchaseRequest = require(GamePlayButton.FiatPaidAccessPostPreparePurchaseRequest)
local OpenFiatPurchasePage = require(GamePlayButton.OpenFiatPurchasePage)
local v1 = {}

local function v2(a1) -- Line: 16
    return "luaapp.fiatpaidaccess.prepare-purchase." .. a1
end

function v1.GetFetchingStatus(a1, a2) -- Line: 20; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.fiatpaidaccess.prepare-purchase." .. a2)
end

function v1.Fetch(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: PerformFetch (val), FiatPaidAccessPostPreparePurchaseRequest (val), HttpService (val)
    -- upvalues: OpenFiatPurchasePage (val), ApiFetchGameDetails (val), FetchGamePlayabilityAndProductInfo (val)
    -- upvalues: Promise (val)
    return PerformFetch.Single(
        "luaapp.fiatpaidaccess.prepare-purchase." .. a3,
        function(a1_2)
            -- Line: 25
            -- upvalues: FiatPaidAccessPostPreparePurchaseRequest (upval), a1 (val), a2 (val), a4 (val)
            -- upvalues: HttpService (upval), OpenFiatPurchasePage (upval), ApiFetchGameDetails (upval), a3 (val)
            -- upvalues: FetchGamePlayabilityAndProductInfo (upval), Promise (upval)
            return (FiatPaidAccessPostPreparePurchaseRequest(a1, a2, a4)):andThen(function(a1_3)
                -- Line: 27
                -- upvalues: HttpService (upval), a1_2 (val), OpenFiatPurchasePage (upval), ApiFetchGameDetails (upval)
                -- upvalues: a1 (upval), a3 (upval), FetchGamePlayabilityAndProductInfo (upval), Promise (upval)
                local responseBody = a1_3
                    and a1_3.responseBody and a1_3.responseBody.checkoutUrl

                if responseBody then
                    local v1 = HttpService:JSONDecode(responseBody)

                    if v1 and v1.checkoutUrl then
                        a1_2:dispatch(
                            (OpenFiatPurchasePage(
                                v1.checkoutUrl,
                                function()
                                    -- Line: 34
                                    -- upvalues: a1_2 (upval), ApiFetchGameDetails (upval), a1 (upval), a3 (upval)
                                    -- upvalues: FetchGamePlayabilityAndProductInfo (upval)
                                    a1_2:dispatch(
                                        (ApiFetchGameDetails.Fetch(
                                            a1,
                                            {a3}
                                        ))
                                    )

                                    local v1 = a3
                                    a1_2:dispatch((FetchGamePlayabilityAndProductInfo.Fetch(a1, v1)))
                                end
                            ))
                        )
                        return Promise.resolve(a1_3)
                    end
                end

                return Promise.reject("Invalid Response")
            end)
        end
    )
end

return v1