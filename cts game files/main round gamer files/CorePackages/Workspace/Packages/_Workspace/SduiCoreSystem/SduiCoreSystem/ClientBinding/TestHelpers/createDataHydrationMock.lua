-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.TestHelpers.createDataHydrationMock
-- Decompile time: 6.67 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiDataBinderTransformUtils = require(SduiCoreSystem.ClientBinding.SduiDataBinderTransformUtils)
local snakeToCamel = SduiDataBinderTransformUtils.snakeToCamel
local protobufTimestampToLocalTimeString = SduiDataBinderTransformUtils.protobufTimestampToLocalTimeString
local u11 = {DataStatus = {Ready = "Ready", NotReady = "NotReady", Failed = "Failed"}}

return {
    createDataHydrationMock = function(a1) -- Line: 30; upvalues: u11 (val); types: a1: table?
        local v1 = {
            Badges = a1 and a1.Badges
                or {
                    getBadgeInfoStore = function() -- Line: 51
                        return {
                            getBadgeInfo = function() -- Line: 53
                                return {
                                    data = function() -- Line: 55
                                        return nil
                                    end,
                                    status = function() -- Line: 58
                                        return "NotReady"
                                    end,
                                }
                            end,
                            getBadgeInfos = function() -- Line: 63
                                return {}
                            end,
                            clear = function() -- Line: 66
                            end,
                            dispose = function() -- Line: 67
                            end,
                        }
                    end,
                },
            Game = a1 and a1.Game or nil,
            SocialLink = a1 and a1.SocialLink or nil,
        }
        v1.MarketplaceCatalogCategory = a1 and a1.MarketplaceCatalogCategory
            or {
                getMarketplaceCatalogCategoryStore = function() -- Line: 74
                    return {
                        getMarketplaceCatalogCategory = function() -- Line: 76
                            return {
                                data = function() -- Line: 78
                                    return nil
                                end,
                                status = function() -- Line: 81
                                    return "NotReady"
                                end,
                            }
                        end,
                        getMarketplaceCatalogCategories = function() -- Line: 86
                            return {}
                        end,
                        updateMarketplaceCatalogCategories = function() -- Line: 89
                        end,
                        updateMarketplaceCatalogCategory = function() -- Line: 90
                        end,
                        clear = function() -- Line: 91
                        end,
                        dispose = function() -- Line: 92
                        end,
                    }
                end,
            }
        v1.MarketplaceCatalogSort = a1 and a1.MarketplaceCatalogSort
            or {
                getMarketplaceCatalogSortStore = function() -- Line: 97
                    return {
                        getMarketplaceCatalogSort = function() -- Line: 99
                            return {
                                data = function() -- Line: 101
                                    return nil
                                end,
                                status = function() -- Line: 104
                                    return "NotReady"
                                end,
                            }
                        end,
                        getMarketplaceCatalogSorts = function() -- Line: 109
                            return {}
                        end,
                        updateMarketplaceCatalogSorts = function() -- Line: 112
                        end,
                        updateMarketplaceCatalogSort = function() -- Line: 113
                        end,
                        clear = function() -- Line: 114
                        end,
                        dispose = function() -- Line: 115
                        end,
                    }
                end,
            }
        v1.Song = a1 and a1.Song or nil
        v1.MarketplaceAsset = a1 and a1.MarketplaceAsset or nil
        v1.MarketplaceBundle = a1 and a1.MarketplaceBundle or nil
        v1.MarketplaceLook = a1 and a1.MarketplaceLook or nil
        v1.MarketplaceItemFavorite = a1 and a1.MarketplaceItemFavorite or nil
        v1.CollectibleItem = a1 and a1.CollectibleItem or nil
        v1.MediaAsset = a1 and a1.MediaAsset or nil
        v1.UserProfile = a1 and a1.UserProfile or nil
        v1.NotificationBadge = a1 and a1.NotificationBadge or nil
        v1.LeaderboardStats = a1 and a1.LeaderboardStats or nil
        v1.BuyRobux = a1 and a1.BuyRobux or nil
        v1.DataHydrationTypes = u11

        if a1 and a1.extraFields then
            for i, j in a1.extraFields do
                v1[i] = j
            end
        end

        return v1
    end,
    createSduiDataBinderTransformUtilsMock = function() -- Line: 147; upvalues: snakeToCamel (val), protobufTimestampToLocalTimeString (val)
        return {
            snakeToCamel = snakeToCamel,
            protobufTimestampToLocalTimeString = protobufTimestampToLocalTimeString,
        }
    end,
    snakeToCamel = snakeToCamel,
    protobufTimestampToLocalTimeString = protobufTimestampToLocalTimeString,
    DataHydrationTypesMock = u11,
}