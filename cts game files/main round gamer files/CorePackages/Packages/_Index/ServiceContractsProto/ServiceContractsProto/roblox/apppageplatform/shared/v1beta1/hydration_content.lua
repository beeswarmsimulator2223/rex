-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.hydration_content
-- Decompile time: 239.22 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local badge_data = require(script.Parent.badge_data)
local buy_robux_bonus_item_data = require(script.Parent.buy_robux_bonus_item_data)
local buy_robux_pending_transfer_data = require(script.Parent.buy_robux_pending_transfer_data)
local buy_robux_product_data = require(script.Parent.buy_robux_product_data)
local universe_data = require(script.Parent.universe_data)
local universe_user_favorite_data = require(script.Parent.universe_user_favorite_data)
local universe_user_follow_data = require(script.Parent.universe_user_follow_data)
local universe_user_follow_limit_data = require(script.Parent.universe_user_follow_limit_data)
local universe_user_vote_data = require(script.Parent.universe_user_vote_data)
local universe_user_vote_feedback_metadata_data = require(script.Parent.universe_user_vote_feedback_metadata_data)
local creator_data = require(script.Parent.creator_data)
local event_data = require(script.Parent.event_data)
local song_data = require(script.Parent.song_data)
local game_pass_data = require(script.Parent.game_pass_data)
local playability_data = require(script.Parent.playability_data)
local media_asset_data = require(script.Parent.media_asset_data)
local social_link_data = require(script.Parent.social_link_data)
local marketplace_catalog_category_data = require(script.Parent.marketplace_catalog_category_data)
local marketplace_asset_data = require(script.Parent.marketplace_asset_data)
local marketplace_bundle_data = require(script.Parent.marketplace_bundle_data)
local marketplace_look_data = require(script.Parent.marketplace_look_data)
local marketplace_item_user_favorite_data = require(script.Parent.marketplace_item_user_favorite_data)
local catalog_sort_data = require(script.Parent.catalog_sort_data)
local game_developer_product_data = require(script.Parent.game_developer_product_data)
local game_subscription_data = require(script.Parent.game_subscription_data)
local age_recommendation_data = require(script.Parent.age_recommendation_data)
local user_profile_data = require(script.Parent.user_profile_data)
local moment_data = require(script.Parent.moment_data)
local community_data = require(script.Parent.community_data)
local community_user_membership_data = require(script.Parent.community_user_membership_data)
local friend_recommendation_data = require(script.Parent.friend_recommendation_data)
local notification_badge_data = require(script.Parent.notification_badge_data)
local universe_private_server_data = require(script.Parent.universe_private_server_data)
local collectible_item_data = require(script.Parent.collectible_item_data)
local leaderboard_stats_data = require(script.Parent.leaderboard_stats_data)
local user_library_saved_state_data = require(script.Parent.user_library_saved_state_data)
local vote_data = require(script.Parent.vote_data)
local u205 = {}
u205.__index = u205

function u205.new(a1) -- Line: 1460; upvalues: u205 (val); types: a1: table?
    local v1 = {badge = if a1 == nil then {} else if a1.badge ~= nil then a1.badge else {}}
    v1.universe = if a1 == nil then {} else if a1.universe ~= nil then a1.universe else {}
    v1.creator = if a1 == nil then {} else if a1.creator ~= nil then a1.creator else {}
    v1.event = if a1 == nil then {} else if a1.event ~= nil then a1.event else {}
    v1.song = if a1 == nil then {} else if a1.song ~= nil then a1.song else {}
    v1.game_pass = if a1 == nil then {} else if a1.game_pass ~= nil then a1.game_pass else {}
    v1.media_asset = if a1 == nil then
        {}
    else
        if a1.media_asset ~= nil then a1.media_asset else {}
    v1.social_link = if a1 == nil then
        {}
    else
        if a1.social_link ~= nil then a1.social_link else {}
    v1.game_developer_product = if a1 == nil then
        {}
    else
        if a1.game_developer_product ~= nil then a1.game_developer_product else {}
    v1.game_subscription = if a1 == nil then
        {}
    else
        if a1.game_subscription ~= nil then a1.game_subscription else {}
    v1.marketplace_catalog_category = if a1 == nil then
        {}
    else
        if a1.marketplace_catalog_category ~= nil then a1.marketplace_catalog_category else {}
    v1.marketplace_asset = if a1 == nil then
        {}
    else
        if a1.marketplace_asset ~= nil then a1.marketplace_asset else {}
    v1.marketplace_bundle = if a1 == nil then
        {}
    else
        if a1.marketplace_bundle ~= nil then a1.marketplace_bundle else {}
    v1.marketplace_look = if a1 == nil then
        {}
    else
        if a1.marketplace_look ~= nil then a1.marketplace_look else {}
    v1.catalog_sort = if a1 == nil then
        {}
    else
        if a1.catalog_sort ~= nil then a1.catalog_sort else {}
    v1.age_recommendation = if a1 == nil then
        {}
    else
        if a1.age_recommendation ~= nil then a1.age_recommendation else {}
    v1.universe_user_follow = if a1 == nil then
        {}
    else
        if a1.universe_user_follow ~= nil then a1.universe_user_follow else {}
    v1.universe_user_vote = if a1 == nil then
        {}
    else
        if a1.universe_user_vote ~= nil then a1.universe_user_vote else {}
    v1.user_profile = if a1 == nil then
        {}
    else
        if a1.user_profile ~= nil then a1.user_profile else {}
    v1.universe_user_favorite = if a1 == nil then
        {}
    else
        if a1.universe_user_favorite ~= nil then a1.universe_user_favorite else {}
    v1.playability = if a1 == nil then
        {}
    else
        if a1.playability ~= nil then a1.playability else {}
    v1.universe_user_follow_limit = if a1 == nil then
        {}
    else
        if a1.universe_user_follow_limit ~= nil then a1.universe_user_follow_limit else {}
    v1.universe_user_vote_feedback_metadata = if a1 == nil then
        {}
    else
        if a1.universe_user_vote_feedback_metadata ~= nil then
            a1.universe_user_vote_feedback_metadata
        else
            {}
    v1.moment = if a1 == nil then {} else if a1.moment ~= nil then a1.moment else {}
    v1.community = if a1 == nil then {} else if a1.community ~= nil then a1.community else {}
    v1.community_user_membership = if a1 == nil then
        {}
    else
        if a1.community_user_membership ~= nil then a1.community_user_membership else {}
    v1.friend_recommendation = if a1 == nil then
        {}
    else
        if a1.friend_recommendation ~= nil then a1.friend_recommendation else {}
    v1.universe_private_server = if a1 == nil then
        {}
    else
        if a1.universe_private_server ~= nil then a1.universe_private_server else {}
    v1.notification_badge = if a1 == nil then
        {}
    else
        if a1.notification_badge ~= nil then a1.notification_badge else {}
    v1.collectible_item = if a1 == nil then
        {}
    else
        if a1.collectible_item ~= nil then a1.collectible_item else {}
    v1.leaderboard_stats = if a1 == nil then
        {}
    else
        if a1.leaderboard_stats ~= nil then a1.leaderboard_stats else {}
    v1.marketplace_asset_user_favorite = if a1 == nil then
        {}
    else
        if a1.marketplace_asset_user_favorite ~= nil then a1.marketplace_asset_user_favorite else {}
    v1.marketplace_bundle_user_favorite = if a1 == nil then
        {}
    else
        if a1.marketplace_bundle_user_favorite ~= nil then a1.marketplace_bundle_user_favorite else {}
    v1.buy_robux_one_time_product = if a1 == nil then
        {}
    else
        if a1.buy_robux_one_time_product ~= nil then a1.buy_robux_one_time_product else {}
    v1.buy_robux_subscription_product = if a1 == nil then
        {}
    else
        if a1.buy_robux_subscription_product ~= nil then a1.buy_robux_subscription_product else {}
    v1.buy_robux_pending_transfer = if a1 == nil then
        {}
    else
        if a1.buy_robux_pending_transfer ~= nil then a1.buy_robux_pending_transfer else {}
    v1.buy_robux_bonus_item = if a1 == nil then
        {}
    else
        if a1.buy_robux_bonus_item ~= nil then a1.buy_robux_bonus_item else {}
    v1.user_library_saved_state = if a1 == nil then
        {}
    else
        if a1.user_library_saved_state ~= nil then a1.user_library_saved_state else {}
    v1.game_pass_vote = if a1 == nil then
        {}
    else
        if a1.game_pass_vote ~= nil then a1.game_pass_vote else {}

    return (setmetatable(v1, u205))
end

function u205:encode() -- Line: 1537; upvalues: proto (val)
    local v1, v2, v3, v4, v5
    local v6 = buffer.create(0)
    local v7 = 0

    if self.badge ~= nil and next(self.badge) ~= nil then
        for i, j in self.badge do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i)
            v4 = v1
            v1 = j:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 1, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe ~= nil and next(self.universe) ~= nil then
        for k, n in self.universe do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v4 = v1
            v1 = n:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.creator ~= nil and next(self.creator) ~= nil then
        for m, i5 in self.creator do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v4 = v1
            v1 = i5:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 3, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.event ~= nil and next(self.event) ~= nil then
        for i6, i7 in self.event do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i6)
            v4 = v1
            v1 = i7:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 4, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.song ~= nil and next(self.song) ~= nil then
        for i8, i9 in self.song do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i8)
            v4 = v1
            v1 = i9:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 5, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.game_pass ~= nil and next(self.game_pass) ~= nil then
        for i10, i11 in self.game_pass do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i10)
            v4 = v1
            v1 = i11:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 6, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.media_asset ~= nil and next(self.media_asset) ~= nil then
        for i12, i13 in self.media_asset do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i12)
            v4 = v1
            v1 = i13:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 7, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.social_link ~= nil and next(self.social_link) ~= nil then
        for i14, i15 in self.social_link do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i14)
            v4 = v1
            v1 = i15:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 8, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.game_developer_product ~= nil and next(self.game_developer_product) ~= nil then
        for i16, i17 in self.game_developer_product do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i16)
            v4 = v1
            v1 = i17:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 9, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.game_subscription ~= nil and next(self.game_subscription) ~= nil then
        for i18, i19 in self.game_subscription do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i18)
            v4 = v1
            v1 = i19:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 10, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.marketplace_catalog_category ~= nil and next(self.marketplace_catalog_category) ~= nil then
        for i20, i21 in self.marketplace_catalog_category do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i20)
            v4 = v1
            v1 = i21:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 11, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.marketplace_asset ~= nil and next(self.marketplace_asset) ~= nil then
        for i22, i23 in self.marketplace_asset do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i22)
            v4 = v1
            v1 = i23:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 12, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.marketplace_bundle ~= nil and next(self.marketplace_bundle) ~= nil then
        for i24, i25 in self.marketplace_bundle do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i24)
            v4 = v1
            v1 = i25:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 13, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.marketplace_look ~= nil and next(self.marketplace_look) ~= nil then
        for i26, i27 in self.marketplace_look do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i26)
            v4 = v1
            v1 = i27:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 14, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.catalog_sort ~= nil and next(self.catalog_sort) ~= nil then
        for i28, i29 in self.catalog_sort do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i28)
            v4 = v1
            v1 = i29:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 15, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.age_recommendation ~= nil and next(self.age_recommendation) ~= nil then
        for i30, i31 in self.age_recommendation do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i30)
            v4 = v1
            v1 = i31:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 16, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe_user_follow ~= nil and next(self.universe_user_follow) ~= nil then
        for i32, i33 in self.universe_user_follow do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i32)
            v4 = v1
            v1 = i33:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 17, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe_user_vote ~= nil and next(self.universe_user_vote) ~= nil then
        for i34, i35 in self.universe_user_vote do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i34)
            v4 = v1
            v1 = i35:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 18, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.user_profile ~= nil and next(self.user_profile) ~= nil then
        for i36, i37 in self.user_profile do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i36)
            v4 = v1
            v1 = i37:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 19, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe_user_favorite ~= nil and next(self.universe_user_favorite) ~= nil then
        for i38, i39 in self.universe_user_favorite do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i38)
            v4 = v1
            v1 = i39:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 20, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.playability ~= nil and next(self.playability) ~= nil then
        for i40, i41 in self.playability do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i40)
            v4 = v1
            v1 = i41:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 21, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe_user_follow_limit ~= nil and next(self.universe_user_follow_limit) ~= nil then
        for i42, i43 in self.universe_user_follow_limit do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i42)
            v4 = v1
            v1 = i43:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 22, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe_user_vote_feedback_metadata ~= nil
        and next(self.universe_user_vote_feedback_metadata) ~= nil then
        for i44, i45 in self.universe_user_vote_feedback_metadata do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i44)
            v4 = v1
            v1 = i45:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 23, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.moment ~= nil and next(self.moment) ~= nil then
        for i46, i47 in self.moment do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i46)
            v4 = v1
            v1 = i47:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 24, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.community ~= nil and next(self.community) ~= nil then
        for i48, i49 in self.community do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i48)
            v4 = v1
            v1 = i49:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 25, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.community_user_membership ~= nil and next(self.community_user_membership) ~= nil then
        for i50, i51 in self.community_user_membership do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i50)
            v4 = v1
            v1 = i51:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 26, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.friend_recommendation ~= nil and next(self.friend_recommendation) ~= nil then
        for i52, i53 in self.friend_recommendation do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i52)
            v4 = v1
            v1 = i53:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 27, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.universe_private_server ~= nil and next(self.universe_private_server) ~= nil then
        for i54, i55 in self.universe_private_server do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i54)
            v4 = v1
            v1 = i55:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 28, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.notification_badge ~= nil and next(self.notification_badge) ~= nil then
        for i56, i57 in self.notification_badge do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i56)
            v4 = v1
            v1 = i57:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 29, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.collectible_item ~= nil and next(self.collectible_item) ~= nil then
        for i58, i59 in self.collectible_item do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i58)
            v4 = v1
            v1 = i59:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 30, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.leaderboard_stats ~= nil and next(self.leaderboard_stats) ~= nil then
        for i60, i61 in self.leaderboard_stats do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i60)
            v4 = v1
            v1 = i61:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 31, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.marketplace_asset_user_favorite ~= nil
        and next(self.marketplace_asset_user_favorite) ~= nil then
        for i62, i63 in self.marketplace_asset_user_favorite do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i62)
            v4 = v1
            v1 = i63:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 32, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.marketplace_bundle_user_favorite ~= nil
        and next(self.marketplace_bundle_user_favorite) ~= nil then
        for i64, i65 in self.marketplace_bundle_user_favorite do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i64)
            v4 = v1
            v1 = i65:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 33, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.buy_robux_one_time_product ~= nil and next(self.buy_robux_one_time_product) ~= nil then
        for i66, i67 in self.buy_robux_one_time_product do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i66)
            v4 = v1
            v1 = i67:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 34, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.buy_robux_subscription_product ~= nil
        and next(self.buy_robux_subscription_product) ~= nil then
        for i68, i69 in self.buy_robux_subscription_product do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i68)
            v4 = v1
            v1 = i69:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 35, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.buy_robux_pending_transfer ~= nil and next(self.buy_robux_pending_transfer) ~= nil then
        for i70, i71 in self.buy_robux_pending_transfer do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i70)
            v4 = v1
            v1 = i71:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 36, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.buy_robux_bonus_item ~= nil and next(self.buy_robux_bonus_item) ~= nil then
        for i72, i73 in self.buy_robux_bonus_item do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i72)
            v4 = v1
            v1 = i73:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 37, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.user_library_saved_state ~= nil and next(self.user_library_saved_state) ~= nil then
        for i74, i75 in self.user_library_saved_state do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i74)
            v4 = v1
            v1 = i75:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 38, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    if self.game_pass_vote ~= nil and next(self.game_pass_vote) ~= nil then
        for i76, i77 in self.game_pass_vote do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i76)
            v4 = v1
            v1 = i77:encode()
            v2, v3 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
            v4 = v2
            v5 = v3
            v2, v3 = proto.writeTag(v6, v7, 39, proto.wireTypes.lengthDelimited)
            v2, v3 = proto.writeBuffer(v2, v3, v4, v5)
            v6 = v2
            v7 = v3
        end
    end

    local v8 = buffer.create(v7)
    buffer.copy(v8, 0, v6, 0, v7)

    return v8
end

function u205.decode(a1)
    -- Line: 2095
    -- upvalues: u205 (val), proto (val), u19 (val), badge_data (val), universe_data (val), creator_data (val)
    -- upvalues: event_data (val), song_data (val), game_pass_data (val), media_asset_data (val), social_link_data (val)
    -- upvalues: game_developer_product_data (val), game_subscription_data (val)
    -- upvalues: marketplace_catalog_category_data (val), marketplace_asset_data (val), marketplace_bundle_data (val)
    -- upvalues: marketplace_look_data (val), catalog_sort_data (val), age_recommendation_data (val)
    -- upvalues: universe_user_follow_data (val), universe_user_vote_data (val), user_profile_data (val)
    -- upvalues: universe_user_favorite_data (val), playability_data (val), universe_user_follow_limit_data (val)
    -- upvalues: universe_user_vote_feedback_metadata_data (val), moment_data (val), community_data (val)
    -- upvalues: community_user_membership_data (val), friend_recommendation_data (val)
    -- upvalues: universe_private_server_data (val), notification_badge_data (val), collectible_item_data (val)
    -- upvalues: leaderboard_stats_data (val), marketplace_item_user_favorite_data (val), buy_robux_product_data (val)
    -- upvalues: buy_robux_pending_transfer_data (val), buy_robux_bonus_item_data (val)
    -- upvalues: user_library_saved_state_data (val), vote_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u205.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_BadgeEntry.decode(v4)
            v5 = badge_data.BadgeData.new()
            v6.badge[v4.key or ""] = v4.value or v5
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniverseEntry.decode(v4)
            v5 = universe_data.UniverseData.new()
            v6.universe[v4.key or ""] = v4.value or v5
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_CreatorEntry.decode(v4)
            v5 = creator_data.CreatorData.new()
            v6.creator[v4.key or ""] = v4.value or v5
        elseif v1 == 4 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_EventEntry.decode(v4)
            v5 = event_data.EventData.new()
            v6.event[v4.key or ""] = v4.value or v5
        elseif v1 == 5 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_SongEntry.decode(v4)
            v5 = song_data.SongData.new()
            v6.song[v4.key or ""] = v4.value or v5
        elseif v1 == 6 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_GamePassEntry.decode(v4)
            v5 = game_pass_data.GamePassData.new()
            v6.game_pass[v4.key or ""] = v4.value or v5
        elseif v1 == 7 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MediaAssetEntry.decode(v4)
            v5 = media_asset_data.MediaAssetData.new()
            v6.media_asset[v4.key or ""] = v4.value or v5
        elseif v1 == 8 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_SocialLinkEntry.decode(v4)
            v5 = social_link_data.SocialLinkData.new()
            v6.social_link[v4.key or ""] = v4.value or v5
        elseif v1 == 9 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_GameDeveloperProductEntry.decode(v4)
            v5 = game_developer_product_data.GameDeveloperProductData.new()
            v6.game_developer_product[v4.key or ""] = v4.value or v5
        elseif v1 == 10 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_GameSubscriptionEntry.decode(v4)
            v5 = game_subscription_data.GameSubscriptionData.new()
            v6.game_subscription[v4.key or ""] = v4.value or v5
        elseif v1 == 11 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MarketplaceCatalogCategoryEntry.decode(v4)
            v5 = marketplace_catalog_category_data.MarketplaceCatalogCategoryData.new()
            v6.marketplace_catalog_category[v4.key or ""] = v4.value or v5
        elseif v1 == 12 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MarketplaceAssetEntry.decode(v4)
            v5 = marketplace_asset_data.MarketplaceAssetData.new()
            v6.marketplace_asset[v4.key or ""] = v4.value or v5
        elseif v1 == 13 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MarketplaceBundleEntry.decode(v4)
            v5 = marketplace_bundle_data.MarketplaceBundleData.new()
            v6.marketplace_bundle[v4.key or ""] = v4.value or v5
        elseif v1 == 14 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MarketplaceLookEntry.decode(v4)
            v5 = marketplace_look_data.MarketplaceLookData.new()
            v6.marketplace_look[v4.key or ""] = v4.value or v5
        elseif v1 == 15 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_CatalogSortEntry.decode(v4)
            v5 = catalog_sort_data.CatalogSortData.new()
            v6.catalog_sort[v4.key or ""] = v4.value or v5
        elseif v1 == 16 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_AgeRecommendationEntry.decode(v4)
            v5 = age_recommendation_data.AgeRecommendationData.new()
            v6.age_recommendation[v4.key or ""] = v4.value or v5
        elseif v1 == 17 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniverseUserFollowEntry.decode(v4)
            v5 = universe_user_follow_data.UniverseUserFollowData.new()
            v6.universe_user_follow[v4.key or ""] = v4.value or v5
        elseif v1 == 18 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniverseUserVoteEntry.decode(v4)
            v5 = universe_user_vote_data.UniverseUserVoteData.new()
            v6.universe_user_vote[v4.key or ""] = v4.value or v5
        elseif v1 == 19 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UserProfileEntry.decode(v4)
            v5 = user_profile_data.UserProfileData.new()
            v6.user_profile[v4.key or ""] = v4.value or v5
        elseif v1 == 20 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniverseUserFavoriteEntry.decode(v4)
            v5 = universe_user_favorite_data.UniverseUserFavoriteData.new()
            v6.universe_user_favorite[v4.key or ""] = v4.value or v5
        elseif v1 == 21 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_PlayabilityEntry.decode(v4)
            v5 = playability_data.PlayabilityData.new()
            v6.playability[v4.key or ""] = v4.value or v5
        elseif v1 == 22 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniverseUserFollowLimitEntry.decode(v4)
            v5 = universe_user_follow_limit_data.UniverseUserFollowLimitData.new()
            v6.universe_user_follow_limit[v4.key or ""] = v4.value or v5
        elseif v1 == 23 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniverseUserVoteFeedbackMetadataEntry.decode(v4)
            v5 = universe_user_vote_feedback_metadata_data.UniverseUserVoteFeedbackMetadataData.new()
            v6.universe_user_vote_feedback_metadata[v4.key or ""] = v4.value or v5
        elseif v1 == 24 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MomentEntry.decode(v4)
            v5 = moment_data.MomentData.new()
            v6.moment[v4.key or ""] = v4.value or v5
        elseif v1 == 25 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_CommunityEntry.decode(v4)
            v5 = community_data.CommunityData.new()
            v6.community[v4.key or ""] = v4.value or v5
        elseif v1 == 26 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_CommunityUserMembershipEntry.decode(v4)
            v5 = community_user_membership_data.CommunityUserMembershipData.new()
            v6.community_user_membership[v4.key or ""] = v4.value or v5
        elseif v1 == 27 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_FriendRecommendationEntry.decode(v4)
            v5 = friend_recommendation_data.FriendRecommendationData.new()
            v6.friend_recommendation[v4.key or ""] = v4.value or v5
        elseif v1 == 28 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UniversePrivateServerEntry.decode(v4)
            v5 = universe_private_server_data.UniversePrivateServerData.new()
            v6.universe_private_server[v4.key or ""] = v4.value or v5
        elseif v1 == 29 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_NotificationBadgeEntry.decode(v4)
            v5 = notification_badge_data.NotificationBadgeData.new()
            v6.notification_badge[v4.key or ""] = v4.value or v5
        elseif v1 == 30 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_CollectibleItemEntry.decode(v4)
            v5 = collectible_item_data.CollectibleItemData.new()
            v6.collectible_item[v4.key or ""] = v4.value or v5
        elseif v1 == 31 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_LeaderboardStatsEntry.decode(v4)
            v5 = leaderboard_stats_data.LeaderboardStatsData.new()
            v6.leaderboard_stats[v4.key or ""] = v4.value or v5
        elseif v1 == 32 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MarketplaceAssetUserFavoriteEntry.decode(v4)
            v5 = marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.new()
            v6.marketplace_asset_user_favorite[v4.key or ""] = v4.value or v5
        elseif v1 == 33 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_MarketplaceBundleUserFavoriteEntry.decode(v4)
            v5 = marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.new()
            v6.marketplace_bundle_user_favorite[v4.key or ""] = v4.value or v5
        elseif v1 == 34 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_BuyRobuxOneTimeProductEntry.decode(v4)
            v5 = buy_robux_product_data.BuyRobuxOneTimeProductData.new()
            v6.buy_robux_one_time_product[v4.key or ""] = v4.value or v5
        elseif v1 == 35 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_BuyRobuxSubscriptionProductEntry.decode(v4)
            v5 = buy_robux_product_data.BuyRobuxSubscriptionProductData.new()
            v6.buy_robux_subscription_product[v4.key or ""] = v4.value or v5
        elseif v1 == 36 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_BuyRobuxPendingTransferEntry.decode(v4)
            v5 = buy_robux_pending_transfer_data.BuyRobuxPendingTransferData.new()
            v6.buy_robux_pending_transfer[v4.key or ""] = v4.value or v5
        elseif v1 == 37 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_BuyRobuxBonusItemEntry.decode(v4)
            v5 = buy_robux_bonus_item_data.BuyRobuxBonusItemData.new()
            v6.buy_robux_bonus_item[v4.key or ""] = v4.value or v5
        elseif v1 == 38 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_UserLibrarySavedStateEntry.decode(v4)
            v5 = user_library_saved_state_data.UserLibrarySavedStateData.new()
            v6.user_library_saved_state[v4.key or ""] = v4.value or v5
        elseif v1 ~= 39 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.HydrationContent_GamePassVoteEntry.decode(v4)
            v5 = vote_data.VoteData.new()
            v6.game_pass_vote[v4.key or ""] = v4.value or v5
        end
    end

    return v6
end

function u205:jsonEncode() -- Line: 2627
    local v1
    local v2 = {}

    if self.badge ~= nil and next(self.badge) ~= nil then
        v1 = {}

        for i, j in self.badge do
            v1[i] = (j:jsonEncode())
        end

        v2.badge = v1
    end

    if self.universe ~= nil and next(self.universe) ~= nil then
        v1 = {}

        for k, n in self.universe do
            v1[k] = (n:jsonEncode())
        end

        v2.universe = v1
    end

    if self.creator ~= nil and next(self.creator) ~= nil then
        v1 = {}

        for m, i5 in self.creator do
            v1[m] = (i5:jsonEncode())
        end

        v2.creator = v1
    end

    if self.event ~= nil and next(self.event) ~= nil then
        v1 = {}

        for i6, i7 in self.event do
            v1[i6] = (i7:jsonEncode())
        end

        v2.event = v1
    end

    if self.song ~= nil and next(self.song) ~= nil then
        v1 = {}

        for i8, i9 in self.song do
            v1[i8] = (i9:jsonEncode())
        end

        v2.song = v1
    end

    if self.game_pass ~= nil and next(self.game_pass) ~= nil then
        v1 = {}

        for i10, i11 in self.game_pass do
            v1[i10] = (i11:jsonEncode())
        end

        v2.gamePass = v1
    end

    if self.media_asset ~= nil and next(self.media_asset) ~= nil then
        v1 = {}

        for i12, i13 in self.media_asset do
            v1[i12] = (i13:jsonEncode())
        end

        v2.mediaAsset = v1
    end

    if self.social_link ~= nil and next(self.social_link) ~= nil then
        v1 = {}

        for i14, i15 in self.social_link do
            v1[i14] = (i15:jsonEncode())
        end

        v2.socialLink = v1
    end

    if self.game_developer_product ~= nil and next(self.game_developer_product) ~= nil then
        v1 = {}

        for i16, i17 in self.game_developer_product do
            v1[i16] = (i17:jsonEncode())
        end

        v2.gameDeveloperProduct = v1
    end

    if self.game_subscription ~= nil and next(self.game_subscription) ~= nil then
        v1 = {}

        for i18, i19 in self.game_subscription do
            v1[i18] = (i19:jsonEncode())
        end

        v2.gameSubscription = v1
    end

    if self.marketplace_catalog_category ~= nil and next(self.marketplace_catalog_category) ~= nil then
        v1 = {}

        for i20, i21 in self.marketplace_catalog_category do
            v1[i20] = (i21:jsonEncode())
        end

        v2.marketplaceCatalogCategory = v1
    end

    if self.marketplace_asset ~= nil and next(self.marketplace_asset) ~= nil then
        v1 = {}

        for i22, i23 in self.marketplace_asset do
            v1[i22] = (i23:jsonEncode())
        end

        v2.marketplaceAsset = v1
    end

    if self.marketplace_bundle ~= nil and next(self.marketplace_bundle) ~= nil then
        v1 = {}

        for i24, i25 in self.marketplace_bundle do
            v1[i24] = (i25:jsonEncode())
        end

        v2.marketplaceBundle = v1
    end

    if self.marketplace_look ~= nil and next(self.marketplace_look) ~= nil then
        v1 = {}

        for i26, i27 in self.marketplace_look do
            v1[i26] = (i27:jsonEncode())
        end

        v2.marketplaceLook = v1
    end

    if self.catalog_sort ~= nil and next(self.catalog_sort) ~= nil then
        v1 = {}

        for i28, i29 in self.catalog_sort do
            v1[i28] = (i29:jsonEncode())
        end

        v2.catalogSort = v1
    end

    if self.age_recommendation ~= nil and next(self.age_recommendation) ~= nil then
        v1 = {}

        for i30, i31 in self.age_recommendation do
            v1[i30] = (i31:jsonEncode())
        end

        v2.ageRecommendation = v1
    end

    if self.universe_user_follow ~= nil and next(self.universe_user_follow) ~= nil then
        v1 = {}

        for i32, i33 in self.universe_user_follow do
            v1[i32] = (i33:jsonEncode())
        end

        v2.universeUserFollow = v1
    end

    if self.universe_user_vote ~= nil and next(self.universe_user_vote) ~= nil then
        v1 = {}

        for i34, i35 in self.universe_user_vote do
            v1[i34] = (i35:jsonEncode())
        end

        v2.universeUserVote = v1
    end

    if self.user_profile ~= nil and next(self.user_profile) ~= nil then
        v1 = {}

        for i36, i37 in self.user_profile do
            v1[i36] = (i37:jsonEncode())
        end

        v2.userProfile = v1
    end

    if self.universe_user_favorite ~= nil and next(self.universe_user_favorite) ~= nil then
        v1 = {}

        for i38, i39 in self.universe_user_favorite do
            v1[i38] = (i39:jsonEncode())
        end

        v2.universeUserFavorite = v1
    end

    if self.playability ~= nil and next(self.playability) ~= nil then
        v1 = {}

        for i40, i41 in self.playability do
            v1[i40] = (i41:jsonEncode())
        end

        v2.playability = v1
    end

    if self.universe_user_follow_limit ~= nil and next(self.universe_user_follow_limit) ~= nil then
        v1 = {}

        for i42, i43 in self.universe_user_follow_limit do
            v1[i42] = (i43:jsonEncode())
        end

        v2.universeUserFollowLimit = v1
    end

    if self.universe_user_vote_feedback_metadata ~= nil
        and next(self.universe_user_vote_feedback_metadata) ~= nil then
        v1 = {}

        for i44, i45 in self.universe_user_vote_feedback_metadata do
            v1[i44] = (i45:jsonEncode())
        end

        v2.universeUserVoteFeedbackMetadata = v1
    end

    if self.moment ~= nil and next(self.moment) ~= nil then
        v1 = {}

        for i46, i47 in self.moment do
            v1[i46] = (i47:jsonEncode())
        end

        v2.moment = v1
    end

    if self.community ~= nil and next(self.community) ~= nil then
        v1 = {}

        for i48, i49 in self.community do
            v1[i48] = (i49:jsonEncode())
        end

        v2.community = v1
    end

    if self.community_user_membership ~= nil and next(self.community_user_membership) ~= nil then
        v1 = {}

        for i50, i51 in self.community_user_membership do
            v1[i50] = (i51:jsonEncode())
        end

        v2.communityUserMembership = v1
    end

    if self.friend_recommendation ~= nil and next(self.friend_recommendation) ~= nil then
        v1 = {}

        for i52, i53 in self.friend_recommendation do
            v1[i52] = (i53:jsonEncode())
        end

        v2.friendRecommendation = v1
    end

    if self.universe_private_server ~= nil and next(self.universe_private_server) ~= nil then
        v1 = {}

        for i54, i55 in self.universe_private_server do
            v1[i54] = (i55:jsonEncode())
        end

        v2.universePrivateServer = v1
    end

    if self.notification_badge ~= nil and next(self.notification_badge) ~= nil then
        v1 = {}

        for i56, i57 in self.notification_badge do
            v1[i56] = (i57:jsonEncode())
        end

        v2.notificationBadge = v1
    end

    if self.collectible_item ~= nil and next(self.collectible_item) ~= nil then
        v1 = {}

        for i58, i59 in self.collectible_item do
            v1[i58] = (i59:jsonEncode())
        end

        v2.collectibleItem = v1
    end

    if self.leaderboard_stats ~= nil and next(self.leaderboard_stats) ~= nil then
        v1 = {}

        for i60, i61 in self.leaderboard_stats do
            v1[i60] = (i61:jsonEncode())
        end

        v2.leaderboardStats = v1
    end

    if self.marketplace_asset_user_favorite ~= nil
        and next(self.marketplace_asset_user_favorite) ~= nil then
        v1 = {}

        for i62, i63 in self.marketplace_asset_user_favorite do
            v1[i62] = (i63:jsonEncode())
        end

        v2.marketplaceAssetUserFavorite = v1
    end

    if self.marketplace_bundle_user_favorite ~= nil
        and next(self.marketplace_bundle_user_favorite) ~= nil then
        v1 = {}

        for i64, i65 in self.marketplace_bundle_user_favorite do
            v1[i64] = (i65:jsonEncode())
        end

        v2.marketplaceBundleUserFavorite = v1
    end

    if self.buy_robux_one_time_product ~= nil and next(self.buy_robux_one_time_product) ~= nil then
        v1 = {}

        for i66, i67 in self.buy_robux_one_time_product do
            v1[i66] = (i67:jsonEncode())
        end

        v2.buyRobuxOneTimeProduct = v1
    end

    if self.buy_robux_subscription_product ~= nil
        and next(self.buy_robux_subscription_product) ~= nil then
        v1 = {}

        for i68, i69 in self.buy_robux_subscription_product do
            v1[i68] = (i69:jsonEncode())
        end

        v2.buyRobuxSubscriptionProduct = v1
    end

    if self.buy_robux_pending_transfer ~= nil and next(self.buy_robux_pending_transfer) ~= nil then
        v1 = {}

        for i70, i71 in self.buy_robux_pending_transfer do
            v1[i70] = (i71:jsonEncode())
        end

        v2.buyRobuxPendingTransfer = v1
    end

    if self.buy_robux_bonus_item ~= nil and next(self.buy_robux_bonus_item) ~= nil then
        v1 = {}

        for i72, i73 in self.buy_robux_bonus_item do
            v1[i72] = (i73:jsonEncode())
        end

        v2.buyRobuxBonusItem = v1
    end

    if self.user_library_saved_state ~= nil and next(self.user_library_saved_state) ~= nil then
        v1 = {}

        for i74, i75 in self.user_library_saved_state do
            v1[i74] = (i75:jsonEncode())
        end

        v2.userLibrarySavedState = v1
    end

    if self.game_pass_vote ~= nil and next(self.game_pass_vote) ~= nil then
        v1 = {}

        for i76, i77 in self.game_pass_vote do
            v1[i76] = (i77:jsonEncode())
        end

        v2.gamePassVote = v1
    end

    return v2
end

function u205.jsonDecode(a1)
    -- Line: 2948
    -- upvalues: u205 (val), badge_data (val), universe_data (val), creator_data (val), event_data (val)
    -- upvalues: song_data (val), game_pass_data (val), media_asset_data (val), social_link_data (val)
    -- upvalues: game_developer_product_data (val), game_subscription_data (val)
    -- upvalues: marketplace_catalog_category_data (val), marketplace_asset_data (val), marketplace_bundle_data (val)
    -- upvalues: marketplace_look_data (val), catalog_sort_data (val), age_recommendation_data (val)
    -- upvalues: universe_user_follow_data (val), universe_user_vote_data (val), user_profile_data (val)
    -- upvalues: universe_user_favorite_data (val), playability_data (val), universe_user_follow_limit_data (val)
    -- upvalues: universe_user_vote_feedback_metadata_data (val), moment_data (val), community_data (val)
    -- upvalues: community_user_membership_data (val), friend_recommendation_data (val)
    -- upvalues: universe_private_server_data (val), notification_badge_data (val), collectible_item_data (val)
    -- upvalues: leaderboard_stats_data (val), marketplace_item_user_favorite_data (val), buy_robux_product_data (val)
    -- upvalues: buy_robux_pending_transfer_data (val), buy_robux_bonus_item_data (val)
    -- upvalues: user_library_saved_state_data (val), vote_data (val)
    -- types: a1: table
    local v1
    local v2 = u205.new()

    if a1.badge ~= nil then
        v1 = {}

        for i, j in a1.badge do
            v1[i] = (badge_data.BadgeData.jsonDecode(j))
        end

        v2.badge = v1
    end

    if a1.universe ~= nil then
        v1 = {}

        for k, n in a1.universe do
            v1[k] = (universe_data.UniverseData.jsonDecode(n))
        end

        v2.universe = v1
    end

    if a1.creator ~= nil then
        v1 = {}

        for m, i5 in a1.creator do
            v1[m] = (creator_data.CreatorData.jsonDecode(i5))
        end

        v2.creator = v1
    end

    if a1.event ~= nil then
        v1 = {}

        for i6, i7 in a1.event do
            v1[i6] = (event_data.EventData.jsonDecode(i7))
        end

        v2.event = v1
    end

    if a1.song ~= nil then
        v1 = {}

        for i8, i9 in a1.song do
            v1[i8] = (song_data.SongData.jsonDecode(i9))
        end

        v2.song = v1
    end

    if a1.game_pass ~= nil then
        v1 = {}

        for i10, i11 in a1.game_pass do
            v1[i10] = (game_pass_data.GamePassData.jsonDecode(i11))
        end

        v2.game_pass = v1
    end

    if a1.gamePass ~= nil then
        v1 = {}

        for i12, i13 in a1.gamePass do
            v1[i12] = (game_pass_data.GamePassData.jsonDecode(i13))
        end

        v2.game_pass = v1
    end

    if a1.media_asset ~= nil then
        v1 = {}

        for i14, i15 in a1.media_asset do
            v1[i14] = (media_asset_data.MediaAssetData.jsonDecode(i15))
        end

        v2.media_asset = v1
    end

    if a1.mediaAsset ~= nil then
        v1 = {}

        for i16, i17 in a1.mediaAsset do
            v1[i16] = (media_asset_data.MediaAssetData.jsonDecode(i17))
        end

        v2.media_asset = v1
    end

    if a1.social_link ~= nil then
        v1 = {}

        for i18, i19 in a1.social_link do
            v1[i18] = (social_link_data.SocialLinkData.jsonDecode(i19))
        end

        v2.social_link = v1
    end

    if a1.socialLink ~= nil then
        v1 = {}

        for i20, i21 in a1.socialLink do
            v1[i20] = (social_link_data.SocialLinkData.jsonDecode(i21))
        end

        v2.social_link = v1
    end

    if a1.game_developer_product ~= nil then
        v1 = {}

        for i22, i23 in a1.game_developer_product do
            v1[i22] = (game_developer_product_data.GameDeveloperProductData.jsonDecode(i23))
        end

        v2.game_developer_product = v1
    end

    if a1.gameDeveloperProduct ~= nil then
        v1 = {}

        for i24, i25 in a1.gameDeveloperProduct do
            v1[i24] = (game_developer_product_data.GameDeveloperProductData.jsonDecode(i25))
        end

        v2.game_developer_product = v1
    end

    if a1.game_subscription ~= nil then
        v1 = {}

        for i26, i27 in a1.game_subscription do
            v1[i26] = (game_subscription_data.GameSubscriptionData.jsonDecode(i27))
        end

        v2.game_subscription = v1
    end

    if a1.gameSubscription ~= nil then
        v1 = {}

        for i28, i29 in a1.gameSubscription do
            v1[i28] = (game_subscription_data.GameSubscriptionData.jsonDecode(i29))
        end

        v2.game_subscription = v1
    end

    if a1.marketplace_catalog_category ~= nil then
        v1 = {}

        for i30, i31 in a1.marketplace_catalog_category do
            v1[i30] = (marketplace_catalog_category_data.MarketplaceCatalogCategoryData.jsonDecode(i31))
        end

        v2.marketplace_catalog_category = v1
    end

    if a1.marketplaceCatalogCategory ~= nil then
        v1 = {}

        for i32, i33 in a1.marketplaceCatalogCategory do
            v1[i32] = (marketplace_catalog_category_data.MarketplaceCatalogCategoryData.jsonDecode(i33))
        end

        v2.marketplace_catalog_category = v1
    end

    if a1.marketplace_asset ~= nil then
        v1 = {}

        for i34, i35 in a1.marketplace_asset do
            v1[i34] = (marketplace_asset_data.MarketplaceAssetData.jsonDecode(i35))
        end

        v2.marketplace_asset = v1
    end

    if a1.marketplaceAsset ~= nil then
        v1 = {}

        for i36, i37 in a1.marketplaceAsset do
            v1[i36] = (marketplace_asset_data.MarketplaceAssetData.jsonDecode(i37))
        end

        v2.marketplace_asset = v1
    end

    if a1.marketplace_bundle ~= nil then
        v1 = {}

        for i38, i39 in a1.marketplace_bundle do
            v1[i38] = (marketplace_bundle_data.MarketplaceBundleData.jsonDecode(i39))
        end

        v2.marketplace_bundle = v1
    end

    if a1.marketplaceBundle ~= nil then
        v1 = {}

        for i40, i41 in a1.marketplaceBundle do
            v1[i40] = (marketplace_bundle_data.MarketplaceBundleData.jsonDecode(i41))
        end

        v2.marketplace_bundle = v1
    end

    if a1.marketplace_look ~= nil then
        v1 = {}

        for i42, i43 in a1.marketplace_look do
            v1[i42] = (marketplace_look_data.MarketplaceLookData.jsonDecode(i43))
        end

        v2.marketplace_look = v1
    end

    if a1.marketplaceLook ~= nil then
        v1 = {}

        for i44, i45 in a1.marketplaceLook do
            v1[i44] = (marketplace_look_data.MarketplaceLookData.jsonDecode(i45))
        end

        v2.marketplace_look = v1
    end

    if a1.catalog_sort ~= nil then
        v1 = {}

        for i46, i47 in a1.catalog_sort do
            v1[i46] = (catalog_sort_data.CatalogSortData.jsonDecode(i47))
        end

        v2.catalog_sort = v1
    end

    if a1.catalogSort ~= nil then
        v1 = {}

        for i48, i49 in a1.catalogSort do
            v1[i48] = (catalog_sort_data.CatalogSortData.jsonDecode(i49))
        end

        v2.catalog_sort = v1
    end

    if a1.age_recommendation ~= nil then
        v1 = {}

        for i50, i51 in a1.age_recommendation do
            v1[i50] = (age_recommendation_data.AgeRecommendationData.jsonDecode(i51))
        end

        v2.age_recommendation = v1
    end

    if a1.ageRecommendation ~= nil then
        v1 = {}

        for i52, i53 in a1.ageRecommendation do
            v1[i52] = (age_recommendation_data.AgeRecommendationData.jsonDecode(i53))
        end

        v2.age_recommendation = v1
    end

    if a1.universe_user_follow ~= nil then
        v1 = {}

        for i54, i55 in a1.universe_user_follow do
            v1[i54] = (universe_user_follow_data.UniverseUserFollowData.jsonDecode(i55))
        end

        v2.universe_user_follow = v1
    end

    if a1.universeUserFollow ~= nil then
        v1 = {}

        for i56, i57 in a1.universeUserFollow do
            v1[i56] = (universe_user_follow_data.UniverseUserFollowData.jsonDecode(i57))
        end

        v2.universe_user_follow = v1
    end

    if a1.universe_user_vote ~= nil then
        v1 = {}

        for i58, i59 in a1.universe_user_vote do
            v1[i58] = (universe_user_vote_data.UniverseUserVoteData.jsonDecode(i59))
        end

        v2.universe_user_vote = v1
    end

    if a1.universeUserVote ~= nil then
        v1 = {}

        for i60, i61 in a1.universeUserVote do
            v1[i60] = (universe_user_vote_data.UniverseUserVoteData.jsonDecode(i61))
        end

        v2.universe_user_vote = v1
    end

    if a1.user_profile ~= nil then
        v1 = {}

        for i62, i63 in a1.user_profile do
            v1[i62] = (user_profile_data.UserProfileData.jsonDecode(i63))
        end

        v2.user_profile = v1
    end

    if a1.userProfile ~= nil then
        v1 = {}

        for i64, i65 in a1.userProfile do
            v1[i64] = (user_profile_data.UserProfileData.jsonDecode(i65))
        end

        v2.user_profile = v1
    end

    if a1.universe_user_favorite ~= nil then
        v1 = {}

        for i66, i67 in a1.universe_user_favorite do
            v1[i66] = (universe_user_favorite_data.UniverseUserFavoriteData.jsonDecode(i67))
        end

        v2.universe_user_favorite = v1
    end

    if a1.universeUserFavorite ~= nil then
        v1 = {}

        for i68, i69 in a1.universeUserFavorite do
            v1[i68] = (universe_user_favorite_data.UniverseUserFavoriteData.jsonDecode(i69))
        end

        v2.universe_user_favorite = v1
    end

    if a1.playability ~= nil then
        v1 = {}

        for i70, i71 in a1.playability do
            v1[i70] = (playability_data.PlayabilityData.jsonDecode(i71))
        end

        v2.playability = v1
    end

    if a1.universe_user_follow_limit ~= nil then
        v1 = {}

        for i72, i73 in a1.universe_user_follow_limit do
            v1[i72] = (universe_user_follow_limit_data.UniverseUserFollowLimitData.jsonDecode(i73))
        end

        v2.universe_user_follow_limit = v1
    end

    if a1.universeUserFollowLimit ~= nil then
        v1 = {}

        for i74, i75 in a1.universeUserFollowLimit do
            v1[i74] = (universe_user_follow_limit_data.UniverseUserFollowLimitData.jsonDecode(i75))
        end

        v2.universe_user_follow_limit = v1
    end

    if a1.universe_user_vote_feedback_metadata ~= nil then
        v1 = {}

        for i76, i77 in a1.universe_user_vote_feedback_metadata do
            v1[i76] = (universe_user_vote_feedback_metadata_data.UniverseUserVoteFeedbackMetadataData.jsonDecode(i77))
        end

        v2.universe_user_vote_feedback_metadata = v1
    end

    if a1.universeUserVoteFeedbackMetadata ~= nil then
        v1 = {}

        for i78, i79 in a1.universeUserVoteFeedbackMetadata do
            v1[i78] = (universe_user_vote_feedback_metadata_data.UniverseUserVoteFeedbackMetadataData.jsonDecode(i79))
        end

        v2.universe_user_vote_feedback_metadata = v1
    end

    if a1.moment ~= nil then
        v1 = {}

        for i80, i81 in a1.moment do
            v1[i80] = (moment_data.MomentData.jsonDecode(i81))
        end

        v2.moment = v1
    end

    if a1.community ~= nil then
        v1 = {}

        for i82, i83 in a1.community do
            v1[i82] = (community_data.CommunityData.jsonDecode(i83))
        end

        v2.community = v1
    end

    if a1.community_user_membership ~= nil then
        v1 = {}

        for i84, i85 in a1.community_user_membership do
            v1[i84] = (community_user_membership_data.CommunityUserMembershipData.jsonDecode(i85))
        end

        v2.community_user_membership = v1
    end

    if a1.communityUserMembership ~= nil then
        v1 = {}

        for i86, i87 in a1.communityUserMembership do
            v1[i86] = (community_user_membership_data.CommunityUserMembershipData.jsonDecode(i87))
        end

        v2.community_user_membership = v1
    end

    if a1.friend_recommendation ~= nil then
        v1 = {}

        for i88, i89 in a1.friend_recommendation do
            v1[i88] = (friend_recommendation_data.FriendRecommendationData.jsonDecode(i89))
        end

        v2.friend_recommendation = v1
    end

    if a1.friendRecommendation ~= nil then
        v1 = {}

        for i90, i91 in a1.friendRecommendation do
            v1[i90] = (friend_recommendation_data.FriendRecommendationData.jsonDecode(i91))
        end

        v2.friend_recommendation = v1
    end

    if a1.universe_private_server ~= nil then
        v1 = {}

        for i92, i93 in a1.universe_private_server do
            v1[i92] = (universe_private_server_data.UniversePrivateServerData.jsonDecode(i93))
        end

        v2.universe_private_server = v1
    end

    if a1.universePrivateServer ~= nil then
        v1 = {}

        for i94, i95 in a1.universePrivateServer do
            v1[i94] = (universe_private_server_data.UniversePrivateServerData.jsonDecode(i95))
        end

        v2.universe_private_server = v1
    end

    if a1.notification_badge ~= nil then
        v1 = {}

        for i96, i97 in a1.notification_badge do
            v1[i96] = (notification_badge_data.NotificationBadgeData.jsonDecode(i97))
        end

        v2.notification_badge = v1
    end

    if a1.notificationBadge ~= nil then
        v1 = {}

        for i98, i99 in a1.notificationBadge do
            v1[i98] = (notification_badge_data.NotificationBadgeData.jsonDecode(i99))
        end

        v2.notification_badge = v1
    end

    if a1.collectible_item ~= nil then
        v1 = {}

        for i100, i101 in a1.collectible_item do
            v1[i100] = (collectible_item_data.CollectibleItemData.jsonDecode(i101))
        end

        v2.collectible_item = v1
    end

    if a1.collectibleItem ~= nil then
        v1 = {}

        for i102, i103 in a1.collectibleItem do
            v1[i102] = (collectible_item_data.CollectibleItemData.jsonDecode(i103))
        end

        v2.collectible_item = v1
    end

    if a1.leaderboard_stats ~= nil then
        v1 = {}

        for i104, i105 in a1.leaderboard_stats do
            v1[i104] = (leaderboard_stats_data.LeaderboardStatsData.jsonDecode(i105))
        end

        v2.leaderboard_stats = v1
    end

    if a1.leaderboardStats ~= nil then
        v1 = {}

        for i106, i107 in a1.leaderboardStats do
            v1[i106] = (leaderboard_stats_data.LeaderboardStatsData.jsonDecode(i107))
        end

        v2.leaderboard_stats = v1
    end

    if a1.marketplace_asset_user_favorite ~= nil then
        v1 = {}

        for i108, i109 in a1.marketplace_asset_user_favorite do
            v1[i108] = (marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.jsonDecode(i109))
        end

        v2.marketplace_asset_user_favorite = v1
    end

    if a1.marketplaceAssetUserFavorite ~= nil then
        v1 = {}

        for i110, i111 in a1.marketplaceAssetUserFavorite do
            v1[i110] = (marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.jsonDecode(i111))
        end

        v2.marketplace_asset_user_favorite = v1
    end

    if a1.marketplace_bundle_user_favorite ~= nil then
        v1 = {}

        for i112, i113 in a1.marketplace_bundle_user_favorite do
            v1[i112] = (marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.jsonDecode(i113))
        end

        v2.marketplace_bundle_user_favorite = v1
    end

    if a1.marketplaceBundleUserFavorite ~= nil then
        v1 = {}

        for i114, i115 in a1.marketplaceBundleUserFavorite do
            v1[i114] = (marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.jsonDecode(i115))
        end

        v2.marketplace_bundle_user_favorite = v1
    end

    if a1.buy_robux_one_time_product ~= nil then
        v1 = {}

        for i116, i117 in a1.buy_robux_one_time_product do
            v1[i116] = (buy_robux_product_data.BuyRobuxOneTimeProductData.jsonDecode(i117))
        end

        v2.buy_robux_one_time_product = v1
    end

    if a1.buyRobuxOneTimeProduct ~= nil then
        v1 = {}

        for i118, i119 in a1.buyRobuxOneTimeProduct do
            v1[i118] = (buy_robux_product_data.BuyRobuxOneTimeProductData.jsonDecode(i119))
        end

        v2.buy_robux_one_time_product = v1
    end

    if a1.buy_robux_subscription_product ~= nil then
        v1 = {}

        for i120, i121 in a1.buy_robux_subscription_product do
            v1[i120] = (buy_robux_product_data.BuyRobuxSubscriptionProductData.jsonDecode(i121))
        end

        v2.buy_robux_subscription_product = v1
    end

    if a1.buyRobuxSubscriptionProduct ~= nil then
        v1 = {}

        for i122, i123 in a1.buyRobuxSubscriptionProduct do
            v1[i122] = (buy_robux_product_data.BuyRobuxSubscriptionProductData.jsonDecode(i123))
        end

        v2.buy_robux_subscription_product = v1
    end

    if a1.buy_robux_pending_transfer ~= nil then
        v1 = {}

        for i124, i125 in a1.buy_robux_pending_transfer do
            v1[i124] = (buy_robux_pending_transfer_data.BuyRobuxPendingTransferData.jsonDecode(i125))
        end

        v2.buy_robux_pending_transfer = v1
    end

    if a1.buyRobuxPendingTransfer ~= nil then
        v1 = {}

        for i126, i127 in a1.buyRobuxPendingTransfer do
            v1[i126] = (buy_robux_pending_transfer_data.BuyRobuxPendingTransferData.jsonDecode(i127))
        end

        v2.buy_robux_pending_transfer = v1
    end

    if a1.buy_robux_bonus_item ~= nil then
        v1 = {}

        for i128, i129 in a1.buy_robux_bonus_item do
            v1[i128] = (buy_robux_bonus_item_data.BuyRobuxBonusItemData.jsonDecode(i129))
        end

        v2.buy_robux_bonus_item = v1
    end

    if a1.buyRobuxBonusItem ~= nil then
        v1 = {}

        for i130, i131 in a1.buyRobuxBonusItem do
            v1[i130] = (buy_robux_bonus_item_data.BuyRobuxBonusItemData.jsonDecode(i131))
        end

        v2.buy_robux_bonus_item = v1
    end

    if a1.user_library_saved_state ~= nil then
        v1 = {}

        for i132, i133 in a1.user_library_saved_state do
            v1[i132] = (user_library_saved_state_data.UserLibrarySavedStateData.jsonDecode(i133))
        end

        v2.user_library_saved_state = v1
    end

    if a1.userLibrarySavedState ~= nil then
        v1 = {}

        for i134, i135 in a1.userLibrarySavedState do
            v1[i134] = (user_library_saved_state_data.UserLibrarySavedStateData.jsonDecode(i135))
        end

        v2.user_library_saved_state = v1
    end

    if a1.game_pass_vote ~= nil then
        v1 = {}

        for i136, i137 in a1.game_pass_vote do
            v1[i136] = (vote_data.VoteData.jsonDecode(i137))
        end

        v2.game_pass_vote = v1
    end

    if a1.gamePassVote ~= nil then
        v1 = {}

        for i138, i139 in a1.gamePassVote do
            v1[i138] = (vote_data.VoteData.jsonDecode(i139))
        end

        v2.game_pass_vote = v1
    end

    return v2
end

u205.descriptor = {name = "HydrationContent", fullName = "roblox.apppageplatform.shared.v1beta1.HydrationContent"}
u19.HydrationContent = u205

typeRegistry.default:register(u19.HydrationContent)

local u217 = {}
u217.__index = u217

function u217.new(a1) -- Line: 3815; upvalues: u217 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u217))
end

function u217:encode() -- Line: 3824; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u217.decode(a1) -- Line: 3844; upvalues: u217 (val), proto (val), badge_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u217.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = badge_data.BadgeData.decode(v4)
        end
    end

    return v6
end

function u217:jsonEncode() -- Line: 3892
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u217.jsonDecode(a1) -- Line: 3906; upvalues: u217 (val), badge_data (val); types: a1: table
    local v1 = u217.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = badge_data.BadgeData.jsonDecode(a1.value)
    end

    return v1
end

u217.descriptor = {name = "HydrationContent_BadgeEntry", fullName = "roblox.apppageplatform.shared.v1beta1.BadgeEntry"}
u19.HydrationContent_BadgeEntry = u217

typeRegistry.default:register(u19.HydrationContent_BadgeEntry)

local u229 = {}
u229.__index = u229

function u229.new(a1) -- Line: 3934; upvalues: u229 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u229))
end

function u229:encode() -- Line: 3943; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u229.decode(a1) -- Line: 3963; upvalues: u229 (val), proto (val), universe_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u229.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_data.UniverseData.decode(v4)
        end
    end

    return v6
end

function u229:jsonEncode() -- Line: 4011
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u229.jsonDecode(a1) -- Line: 4025; upvalues: u229 (val), universe_data (val); types: a1: table
    local v1 = u229.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_data.UniverseData.jsonDecode(a1.value)
    end

    return v1
end

u229.descriptor = {
    name = "HydrationContent_UniverseEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseEntry",
}
u19.HydrationContent_UniverseEntry = u229

typeRegistry.default:register(u19.HydrationContent_UniverseEntry)

local u241 = {}
u241.__index = u241

function u241.new(a1) -- Line: 4053; upvalues: u241 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u241))
end

function u241:encode() -- Line: 4062; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u241.decode(a1) -- Line: 4082; upvalues: u241 (val), proto (val), creator_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u241.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = creator_data.CreatorData.decode(v4)
        end
    end

    return v6
end

function u241:jsonEncode() -- Line: 4130
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u241.jsonDecode(a1) -- Line: 4144; upvalues: u241 (val), creator_data (val); types: a1: table
    local v1 = u241.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = creator_data.CreatorData.jsonDecode(a1.value)
    end

    return v1
end

u241.descriptor = {
    name = "HydrationContent_CreatorEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.CreatorEntry",
}
u19.HydrationContent_CreatorEntry = u241

typeRegistry.default:register(u19.HydrationContent_CreatorEntry)

local u253 = {}
u253.__index = u253

function u253.new(a1) -- Line: 4172; upvalues: u253 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u253))
end

function u253:encode() -- Line: 4181; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u253.decode(a1) -- Line: 4201; upvalues: u253 (val), proto (val), event_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u253.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = event_data.EventData.decode(v4)
        end
    end

    return v6
end

function u253:jsonEncode() -- Line: 4249
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u253.jsonDecode(a1) -- Line: 4263; upvalues: u253 (val), event_data (val); types: a1: table
    local v1 = u253.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = event_data.EventData.jsonDecode(a1.value)
    end

    return v1
end

u253.descriptor = {name = "HydrationContent_EventEntry", fullName = "roblox.apppageplatform.shared.v1beta1.EventEntry"}
u19.HydrationContent_EventEntry = u253

typeRegistry.default:register(u19.HydrationContent_EventEntry)

local u265 = {}
u265.__index = u265

function u265.new(a1) -- Line: 4291; upvalues: u265 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u265))
end

function u265:encode() -- Line: 4300; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u265.decode(a1) -- Line: 4320; upvalues: u265 (val), proto (val), song_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u265.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = song_data.SongData.decode(v4)
        end
    end

    return v6
end

function u265:jsonEncode() -- Line: 4368
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u265.jsonDecode(a1) -- Line: 4382; upvalues: u265 (val), song_data (val); types: a1: table
    local v1 = u265.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = song_data.SongData.jsonDecode(a1.value)
    end

    return v1
end

u265.descriptor = {name = "HydrationContent_SongEntry", fullName = "roblox.apppageplatform.shared.v1beta1.SongEntry"}
u19.HydrationContent_SongEntry = u265

typeRegistry.default:register(u19.HydrationContent_SongEntry)

local u277 = {}
u277.__index = u277

function u277.new(a1) -- Line: 4410; upvalues: u277 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u277))
end

function u277:encode() -- Line: 4419; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u277.decode(a1) -- Line: 4439; upvalues: u277 (val), proto (val), game_pass_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u277.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = game_pass_data.GamePassData.decode(v4)
        end
    end

    return v6
end

function u277:jsonEncode() -- Line: 4487
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u277.jsonDecode(a1) -- Line: 4501; upvalues: u277 (val), game_pass_data (val); types: a1: table
    local v1 = u277.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = game_pass_data.GamePassData.jsonDecode(a1.value)
    end

    return v1
end

u277.descriptor = {
    name = "HydrationContent_GamePassEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.GamePassEntry",
}
u19.HydrationContent_GamePassEntry = u277

typeRegistry.default:register(u19.HydrationContent_GamePassEntry)

local u289 = {}
u289.__index = u289

function u289.new(a1) -- Line: 4529; upvalues: u289 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u289))
end

function u289:encode() -- Line: 4538; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u289.decode(a1) -- Line: 4558; upvalues: u289 (val), proto (val), media_asset_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u289.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = media_asset_data.MediaAssetData.decode(v4)
        end
    end

    return v6
end

function u289:jsonEncode() -- Line: 4606
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u289.jsonDecode(a1) -- Line: 4620; upvalues: u289 (val), media_asset_data (val); types: a1: table
    local v1 = u289.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = media_asset_data.MediaAssetData.jsonDecode(a1.value)
    end

    return v1
end

u289.descriptor = {
    name = "HydrationContent_MediaAssetEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MediaAssetEntry",
}
u19.HydrationContent_MediaAssetEntry = u289

typeRegistry.default:register(u19.HydrationContent_MediaAssetEntry)

local u301 = {}
u301.__index = u301

function u301.new(a1) -- Line: 4650; upvalues: u301 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u301))
end

function u301:encode() -- Line: 4659; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u301.decode(a1) -- Line: 4679; upvalues: u301 (val), proto (val), social_link_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u301.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = social_link_data.SocialLinkData.decode(v4)
        end
    end

    return v6
end

function u301:jsonEncode() -- Line: 4727
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u301.jsonDecode(a1) -- Line: 4741; upvalues: u301 (val), social_link_data (val); types: a1: table
    local v1 = u301.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = social_link_data.SocialLinkData.jsonDecode(a1.value)
    end

    return v1
end

u301.descriptor = {
    name = "HydrationContent_SocialLinkEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.SocialLinkEntry",
}
u19.HydrationContent_SocialLinkEntry = u301

typeRegistry.default:register(u19.HydrationContent_SocialLinkEntry)

local u313 = {}
u313.__index = u313

function u313.new(a1) -- Line: 4771; upvalues: u313 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u313))
end

function u313:encode() -- Line: 4780; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u313.decode(a1)
    -- Line: 4802
    -- upvalues: u313 (val), proto (val), game_developer_product_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u313.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = game_developer_product_data.GameDeveloperProductData.decode(v4)
        end
    end

    return v6
end

function u313:jsonEncode() -- Line: 4855
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u313.jsonDecode(a1)
    -- Line: 4871
    -- upvalues: u313 (val), game_developer_product_data (val)
    -- types: a1: table
    local v1 = u313.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = game_developer_product_data.GameDeveloperProductData.jsonDecode(a1.value)
    end

    return v1
end

u313.descriptor = {
    name = "HydrationContent_GameDeveloperProductEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.GameDeveloperProductEntry",
}
u19.HydrationContent_GameDeveloperProductEntry = u313

typeRegistry.default:register(u19.HydrationContent_GameDeveloperProductEntry)

local u325 = {}
u325.__index = u325

function u325.new(a1) -- Line: 4904; upvalues: u325 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u325))
end

function u325:encode() -- Line: 4913; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u325.decode(a1)
    -- Line: 4933
    -- upvalues: u325 (val), proto (val), game_subscription_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u325.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = game_subscription_data.GameSubscriptionData.decode(v4)
        end
    end

    return v6
end

function u325:jsonEncode() -- Line: 4982
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u325.jsonDecode(a1) -- Line: 4996; upvalues: u325 (val), game_subscription_data (val); types: a1: table
    local v1 = u325.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = game_subscription_data.GameSubscriptionData.jsonDecode(a1.value)
    end

    return v1
end

u325.descriptor = {
    name = "HydrationContent_GameSubscriptionEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.GameSubscriptionEntry",
}
u19.HydrationContent_GameSubscriptionEntry = u325

typeRegistry.default:register(u19.HydrationContent_GameSubscriptionEntry)

local u337 = {}
u337.__index = u337

function u337.new(a1) -- Line: 5029; upvalues: u337 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u337))
end

function u337:encode() -- Line: 5041; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u337.decode(a1)
    -- Line: 5063
    -- upvalues: u337 (val), proto (val), marketplace_catalog_category_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u337.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = marketplace_catalog_category_data.MarketplaceCatalogCategoryData.decode(v4)
        end
    end

    return v6
end

function u337:jsonEncode() -- Line: 5116
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u337.jsonDecode(a1)
    -- Line: 5132
    -- upvalues: u337 (val), marketplace_catalog_category_data (val)
    -- types: a1: table
    local v1 = u337.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = marketplace_catalog_category_data.MarketplaceCatalogCategoryData.jsonDecode(a1.value)
    end

    return v1
end

u337.descriptor = {
    name = "HydrationContent_MarketplaceCatalogCategoryEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceCatalogCategoryEntry",
}
u19.HydrationContent_MarketplaceCatalogCategoryEntry = u337

typeRegistry.default:register(u19.HydrationContent_MarketplaceCatalogCategoryEntry)

local u349 = {}
u349.__index = u349

function u349.new(a1) -- Line: 5166; upvalues: u349 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u349))
end

function u349:encode() -- Line: 5175; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u349.decode(a1)
    -- Line: 5195
    -- upvalues: u349 (val), proto (val), marketplace_asset_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u349.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = marketplace_asset_data.MarketplaceAssetData.decode(v4)
        end
    end

    return v6
end

function u349:jsonEncode() -- Line: 5244
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u349.jsonDecode(a1) -- Line: 5258; upvalues: u349 (val), marketplace_asset_data (val); types: a1: table
    local v1 = u349.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = marketplace_asset_data.MarketplaceAssetData.jsonDecode(a1.value)
    end

    return v1
end

u349.descriptor = {
    name = "HydrationContent_MarketplaceAssetEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceAssetEntry",
}
u19.HydrationContent_MarketplaceAssetEntry = u349

typeRegistry.default:register(u19.HydrationContent_MarketplaceAssetEntry)

local u361 = {}
u361.__index = u361

function u361.new(a1) -- Line: 5290; upvalues: u361 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u361))
end

function u361:encode() -- Line: 5299; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u361.decode(a1)
    -- Line: 5319
    -- upvalues: u361 (val), proto (val), marketplace_bundle_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u361.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = marketplace_bundle_data.MarketplaceBundleData.decode(v4)
        end
    end

    return v6
end

function u361:jsonEncode() -- Line: 5370
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u361.jsonDecode(a1) -- Line: 5384; upvalues: u361 (val), marketplace_bundle_data (val); types: a1: table
    local v1 = u361.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = marketplace_bundle_data.MarketplaceBundleData.jsonDecode(a1.value)
    end

    return v1
end

u361.descriptor = {
    name = "HydrationContent_MarketplaceBundleEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceBundleEntry",
}
u19.HydrationContent_MarketplaceBundleEntry = u361

typeRegistry.default:register(u19.HydrationContent_MarketplaceBundleEntry)

local u373 = {}
u373.__index = u373

function u373.new(a1) -- Line: 5417; upvalues: u373 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u373))
end

function u373:encode() -- Line: 5426; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u373.decode(a1)
    -- Line: 5446
    -- upvalues: u373 (val), proto (val), marketplace_look_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u373.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = marketplace_look_data.MarketplaceLookData.decode(v4)
        end
    end

    return v6
end

function u373:jsonEncode() -- Line: 5495
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u373.jsonDecode(a1) -- Line: 5509; upvalues: u373 (val), marketplace_look_data (val); types: a1: table
    local v1 = u373.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = marketplace_look_data.MarketplaceLookData.jsonDecode(a1.value)
    end

    return v1
end

u373.descriptor = {
    name = "HydrationContent_MarketplaceLookEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceLookEntry",
}
u19.HydrationContent_MarketplaceLookEntry = u373

typeRegistry.default:register(u19.HydrationContent_MarketplaceLookEntry)

local u385 = {}
u385.__index = u385

function u385.new(a1) -- Line: 5540; upvalues: u385 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u385))
end

function u385:encode() -- Line: 5549; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u385.decode(a1)
    -- Line: 5569
    -- upvalues: u385 (val), proto (val), catalog_sort_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u385.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = catalog_sort_data.CatalogSortData.decode(v4)
        end
    end

    return v6
end

function u385:jsonEncode() -- Line: 5617
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u385.jsonDecode(a1) -- Line: 5631; upvalues: u385 (val), catalog_sort_data (val); types: a1: table
    local v1 = u385.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = catalog_sort_data.CatalogSortData.jsonDecode(a1.value)
    end

    return v1
end

u385.descriptor = {
    name = "HydrationContent_CatalogSortEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.CatalogSortEntry",
}
u19.HydrationContent_CatalogSortEntry = u385

typeRegistry.default:register(u19.HydrationContent_CatalogSortEntry)

local u397 = {}
u397.__index = u397

function u397.new(a1) -- Line: 5662; upvalues: u397 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u397))
end

function u397:encode() -- Line: 5671; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u397.decode(a1)
    -- Line: 5691
    -- upvalues: u397 (val), proto (val), age_recommendation_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u397.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = age_recommendation_data.AgeRecommendationData.decode(v4)
        end
    end

    return v6
end

function u397:jsonEncode() -- Line: 5742
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u397.jsonDecode(a1) -- Line: 5756; upvalues: u397 (val), age_recommendation_data (val); types: a1: table
    local v1 = u397.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = age_recommendation_data.AgeRecommendationData.jsonDecode(a1.value)
    end

    return v1
end

u397.descriptor = {
    name = "HydrationContent_AgeRecommendationEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.AgeRecommendationEntry",
}
u19.HydrationContent_AgeRecommendationEntry = u397

typeRegistry.default:register(u19.HydrationContent_AgeRecommendationEntry)

local u409 = {}
u409.__index = u409

function u409.new(a1) -- Line: 5789; upvalues: u409 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u409))
end

function u409:encode() -- Line: 5798; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u409.decode(a1)
    -- Line: 5820
    -- upvalues: u409 (val), proto (val), universe_user_follow_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u409.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_user_follow_data.UniverseUserFollowData.decode(v4)
        end
    end

    return v6
end

function u409:jsonEncode() -- Line: 5873
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u409.jsonDecode(a1) -- Line: 5889; upvalues: u409 (val), universe_user_follow_data (val); types: a1: table
    local v1 = u409.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_user_follow_data.UniverseUserFollowData.jsonDecode(a1.value)
    end

    return v1
end

u409.descriptor = {
    name = "HydrationContent_UniverseUserFollowEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserFollowEntry",
}
u19.HydrationContent_UniverseUserFollowEntry = u409

typeRegistry.default:register(u19.HydrationContent_UniverseUserFollowEntry)

local u421 = {}
u421.__index = u421

function u421.new(a1) -- Line: 5922; upvalues: u421 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u421))
end

function u421:encode() -- Line: 5931; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u421.decode(a1)
    -- Line: 5951
    -- upvalues: u421 (val), proto (val), universe_user_vote_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u421.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_user_vote_data.UniverseUserVoteData.decode(v4)
        end
    end

    return v6
end

function u421:jsonEncode() -- Line: 6002
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u421.jsonDecode(a1) -- Line: 6016; upvalues: u421 (val), universe_user_vote_data (val); types: a1: table
    local v1 = u421.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_user_vote_data.UniverseUserVoteData.jsonDecode(a1.value)
    end

    return v1
end

u421.descriptor = {
    name = "HydrationContent_UniverseUserVoteEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserVoteEntry",
}
u19.HydrationContent_UniverseUserVoteEntry = u421

typeRegistry.default:register(u19.HydrationContent_UniverseUserVoteEntry)

local u433 = {}
u433.__index = u433

function u433.new(a1) -- Line: 6048; upvalues: u433 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u433))
end

function u433:encode() -- Line: 6057; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u433.decode(a1)
    -- Line: 6077
    -- upvalues: u433 (val), proto (val), user_profile_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u433.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = user_profile_data.UserProfileData.decode(v4)
        end
    end

    return v6
end

function u433:jsonEncode() -- Line: 6125
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u433.jsonDecode(a1) -- Line: 6139; upvalues: u433 (val), user_profile_data (val); types: a1: table
    local v1 = u433.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = user_profile_data.UserProfileData.jsonDecode(a1.value)
    end

    return v1
end

u433.descriptor = {
    name = "HydrationContent_UserProfileEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UserProfileEntry",
}
u19.HydrationContent_UserProfileEntry = u433

typeRegistry.default:register(u19.HydrationContent_UserProfileEntry)

local u445 = {}
u445.__index = u445

function u445.new(a1) -- Line: 6170; upvalues: u445 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u445))
end

function u445:encode() -- Line: 6179; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u445.decode(a1)
    -- Line: 6201
    -- upvalues: u445 (val), proto (val), universe_user_favorite_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u445.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_user_favorite_data.UniverseUserFavoriteData.decode(v4)
        end
    end

    return v6
end

function u445:jsonEncode() -- Line: 6254
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u445.jsonDecode(a1)
    -- Line: 6270
    -- upvalues: u445 (val), universe_user_favorite_data (val)
    -- types: a1: table
    local v1 = u445.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_user_favorite_data.UniverseUserFavoriteData.jsonDecode(a1.value)
    end

    return v1
end

u445.descriptor = {
    name = "HydrationContent_UniverseUserFavoriteEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserFavoriteEntry",
}
u19.HydrationContent_UniverseUserFavoriteEntry = u445

typeRegistry.default:register(u19.HydrationContent_UniverseUserFavoriteEntry)

local u457 = {}
u457.__index = u457

function u457.new(a1) -- Line: 6303; upvalues: u457 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u457))
end

function u457:encode() -- Line: 6312; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u457.decode(a1) -- Line: 6332; upvalues: u457 (val), proto (val), playability_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u457.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = playability_data.PlayabilityData.decode(v4)
        end
    end

    return v6
end

function u457:jsonEncode() -- Line: 6380
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u457.jsonDecode(a1) -- Line: 6394; upvalues: u457 (val), playability_data (val); types: a1: table
    local v1 = u457.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = playability_data.PlayabilityData.jsonDecode(a1.value)
    end

    return v1
end

u457.descriptor = {
    name = "HydrationContent_PlayabilityEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.PlayabilityEntry",
}
u19.HydrationContent_PlayabilityEntry = u457

typeRegistry.default:register(u19.HydrationContent_PlayabilityEntry)

local u469 = {}
u469.__index = u469

function u469.new(a1) -- Line: 6424; upvalues: u469 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u469))
end

function u469:encode() -- Line: 6433; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u469.decode(a1)
    -- Line: 6455
    -- upvalues: u469 (val), proto (val), universe_user_follow_limit_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u469.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_user_follow_limit_data.UniverseUserFollowLimitData.decode(v4)
        end
    end

    return v6
end

function u469:jsonEncode() -- Line: 6508
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u469.jsonDecode(a1)
    -- Line: 6524
    -- upvalues: u469 (val), universe_user_follow_limit_data (val)
    -- types: a1: table
    local v1 = u469.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_user_follow_limit_data.UniverseUserFollowLimitData.jsonDecode(a1.value)
    end

    return v1
end

u469.descriptor = {
    name = "HydrationContent_UniverseUserFollowLimitEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserFollowLimitEntry",
}
u19.HydrationContent_UniverseUserFollowLimitEntry = u469

typeRegistry.default:register(u19.HydrationContent_UniverseUserFollowLimitEntry)

local u481 = {}
u481.__index = u481

function u481.new(a1) -- Line: 6558; upvalues: u481 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u481))
end

function u481:encode() -- Line: 6570; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u481.decode(a1)
    -- Line: 6592
    -- upvalues: u481 (val), proto (val), universe_user_vote_feedback_metadata_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u481.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_user_vote_feedback_metadata_data.UniverseUserVoteFeedbackMetadataData.decode(v4)
        end
    end

    return v6
end

function u481:jsonEncode() -- Line: 6645
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u481.jsonDecode(a1)
    -- Line: 6661
    -- upvalues: u481 (val), universe_user_vote_feedback_metadata_data (val)
    -- types: a1: table
    local v1 = u481.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_user_vote_feedback_metadata_data.UniverseUserVoteFeedbackMetadataData.jsonDecode(a1.value)
    end

    return v1
end

u481.descriptor = {
    name = "HydrationContent_UniverseUserVoteFeedbackMetadataEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserVoteFeedbackMetadataEntry",
}
u19.HydrationContent_UniverseUserVoteFeedbackMetadataEntry = u481

typeRegistry.default:register(u19.HydrationContent_UniverseUserVoteFeedbackMetadataEntry)

local u493 = {}
u493.__index = u493

function u493.new(a1) -- Line: 6695; upvalues: u493 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u493))
end

function u493:encode() -- Line: 6704; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u493.decode(a1) -- Line: 6724; upvalues: u493 (val), proto (val), moment_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u493.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = moment_data.MomentData.decode(v4)
        end
    end

    return v6
end

function u493:jsonEncode() -- Line: 6772
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u493.jsonDecode(a1) -- Line: 6786; upvalues: u493 (val), moment_data (val); types: a1: table
    local v1 = u493.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = moment_data.MomentData.jsonDecode(a1.value)
    end

    return v1
end

u493.descriptor = {name = "HydrationContent_MomentEntry", fullName = "roblox.apppageplatform.shared.v1beta1.MomentEntry"}
u19.HydrationContent_MomentEntry = u493

typeRegistry.default:register(u19.HydrationContent_MomentEntry)

local u505 = {}
u505.__index = u505

function u505.new(a1) -- Line: 6814; upvalues: u505 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u505))
end

function u505:encode() -- Line: 6823; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u505.decode(a1) -- Line: 6843; upvalues: u505 (val), proto (val), community_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u505.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = community_data.CommunityData.decode(v4)
        end
    end

    return v6
end

function u505:jsonEncode() -- Line: 6891
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u505.jsonDecode(a1) -- Line: 6905; upvalues: u505 (val), community_data (val); types: a1: table
    local v1 = u505.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = community_data.CommunityData.jsonDecode(a1.value)
    end

    return v1
end

u505.descriptor = {
    name = "HydrationContent_CommunityEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.CommunityEntry",
}
u19.HydrationContent_CommunityEntry = u505

typeRegistry.default:register(u19.HydrationContent_CommunityEntry)

local u517 = {}
u517.__index = u517

function u517.new(a1) -- Line: 6933; upvalues: u517 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u517))
end

function u517:encode() -- Line: 6942; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u517.decode(a1)
    -- Line: 6964
    -- upvalues: u517 (val), proto (val), community_user_membership_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u517.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = community_user_membership_data.CommunityUserMembershipData.decode(v4)
        end
    end

    return v6
end

function u517:jsonEncode() -- Line: 7017
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u517.jsonDecode(a1)
    -- Line: 7033
    -- upvalues: u517 (val), community_user_membership_data (val)
    -- types: a1: table
    local v1 = u517.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = community_user_membership_data.CommunityUserMembershipData.jsonDecode(a1.value)
    end

    return v1
end

u517.descriptor = {
    name = "HydrationContent_CommunityUserMembershipEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.CommunityUserMembershipEntry",
}
u19.HydrationContent_CommunityUserMembershipEntry = u517

typeRegistry.default:register(u19.HydrationContent_CommunityUserMembershipEntry)

local u529 = {}
u529.__index = u529

function u529.new(a1) -- Line: 7066; upvalues: u529 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u529))
end

function u529:encode() -- Line: 7075; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u529.decode(a1)
    -- Line: 7097
    -- upvalues: u529 (val), proto (val), friend_recommendation_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u529.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = friend_recommendation_data.FriendRecommendationData.decode(v4)
        end
    end

    return v6
end

function u529:jsonEncode() -- Line: 7150
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u529.jsonDecode(a1) -- Line: 7166; upvalues: u529 (val), friend_recommendation_data (val); types: a1: table
    local v1 = u529.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = friend_recommendation_data.FriendRecommendationData.jsonDecode(a1.value)
    end

    return v1
end

u529.descriptor = {
    name = "HydrationContent_FriendRecommendationEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.FriendRecommendationEntry",
}
u19.HydrationContent_FriendRecommendationEntry = u529

typeRegistry.default:register(u19.HydrationContent_FriendRecommendationEntry)

local u541 = {}
u541.__index = u541

function u541.new(a1) -- Line: 7199; upvalues: u541 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u541))
end

function u541:encode() -- Line: 7208; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u541.decode(a1)
    -- Line: 7230
    -- upvalues: u541 (val), proto (val), universe_private_server_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u541.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = universe_private_server_data.UniversePrivateServerData.decode(v4)
        end
    end

    return v6
end

function u541:jsonEncode() -- Line: 7283
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u541.jsonDecode(a1)
    -- Line: 7299
    -- upvalues: u541 (val), universe_private_server_data (val)
    -- types: a1: table
    local v1 = u541.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = universe_private_server_data.UniversePrivateServerData.jsonDecode(a1.value)
    end

    return v1
end

u541.descriptor = {
    name = "HydrationContent_UniversePrivateServerEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UniversePrivateServerEntry",
}
u19.HydrationContent_UniversePrivateServerEntry = u541

typeRegistry.default:register(u19.HydrationContent_UniversePrivateServerEntry)

local u553 = {}
u553.__index = u553

function u553.new(a1) -- Line: 7332; upvalues: u553 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u553))
end

function u553:encode() -- Line: 7341; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u553.decode(a1)
    -- Line: 7361
    -- upvalues: u553 (val), proto (val), notification_badge_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u553.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = notification_badge_data.NotificationBadgeData.decode(v4)
        end
    end

    return v6
end

function u553:jsonEncode() -- Line: 7412
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u553.jsonDecode(a1) -- Line: 7426; upvalues: u553 (val), notification_badge_data (val); types: a1: table
    local v1 = u553.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = notification_badge_data.NotificationBadgeData.jsonDecode(a1.value)
    end

    return v1
end

u553.descriptor = {
    name = "HydrationContent_NotificationBadgeEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.NotificationBadgeEntry",
}
u19.HydrationContent_NotificationBadgeEntry = u553

typeRegistry.default:register(u19.HydrationContent_NotificationBadgeEntry)

local u565 = {}
u565.__index = u565

function u565.new(a1) -- Line: 7459; upvalues: u565 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u565))
end

function u565:encode() -- Line: 7468; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u565.decode(a1)
    -- Line: 7488
    -- upvalues: u565 (val), proto (val), collectible_item_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u565.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = collectible_item_data.CollectibleItemData.decode(v4)
        end
    end

    return v6
end

function u565:jsonEncode() -- Line: 7537
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u565.jsonDecode(a1) -- Line: 7551; upvalues: u565 (val), collectible_item_data (val); types: a1: table
    local v1 = u565.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = collectible_item_data.CollectibleItemData.jsonDecode(a1.value)
    end

    return v1
end

u565.descriptor = {
    name = "HydrationContent_CollectibleItemEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.CollectibleItemEntry",
}
u19.HydrationContent_CollectibleItemEntry = u565

typeRegistry.default:register(u19.HydrationContent_CollectibleItemEntry)

local u577 = {}
u577.__index = u577

function u577.new(a1) -- Line: 7582; upvalues: u577 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u577))
end

function u577:encode() -- Line: 7591; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u577.decode(a1)
    -- Line: 7611
    -- upvalues: u577 (val), proto (val), leaderboard_stats_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u577.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = leaderboard_stats_data.LeaderboardStatsData.decode(v4)
        end
    end

    return v6
end

function u577:jsonEncode() -- Line: 7660
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u577.jsonDecode(a1) -- Line: 7674; upvalues: u577 (val), leaderboard_stats_data (val); types: a1: table
    local v1 = u577.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = leaderboard_stats_data.LeaderboardStatsData.jsonDecode(a1.value)
    end

    return v1
end

u577.descriptor = {
    name = "HydrationContent_LeaderboardStatsEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.LeaderboardStatsEntry",
}
u19.HydrationContent_LeaderboardStatsEntry = u577

typeRegistry.default:register(u19.HydrationContent_LeaderboardStatsEntry)

local u589 = {}
u589.__index = u589

function u589.new(a1) -- Line: 7707; upvalues: u589 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u589))
end

function u589:encode() -- Line: 7719; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u589.decode(a1)
    -- Line: 7741
    -- upvalues: u589 (val), proto (val), marketplace_item_user_favorite_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u589.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.decode(v4)
        end
    end

    return v6
end

function u589:jsonEncode() -- Line: 7794
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u589.jsonDecode(a1)
    -- Line: 7810
    -- upvalues: u589 (val), marketplace_item_user_favorite_data (val)
    -- types: a1: table
    local v1 = u589.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.jsonDecode(a1.value)
    end

    return v1
end

u589.descriptor = {
    name = "HydrationContent_MarketplaceAssetUserFavoriteEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceAssetUserFavoriteEntry",
}
u19.HydrationContent_MarketplaceAssetUserFavoriteEntry = u589

typeRegistry.default:register(u19.HydrationContent_MarketplaceAssetUserFavoriteEntry)

local u601 = {}
u601.__index = u601

function u601.new(a1) -- Line: 7845; upvalues: u601 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u601))
end

function u601:encode() -- Line: 7857; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u601.decode(a1)
    -- Line: 7879
    -- upvalues: u601 (val), proto (val), marketplace_item_user_favorite_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u601.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.decode(v4)
        end
    end

    return v6
end

function u601:jsonEncode() -- Line: 7932
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u601.jsonDecode(a1)
    -- Line: 7948
    -- upvalues: u601 (val), marketplace_item_user_favorite_data (val)
    -- types: a1: table
    local v1 = u601.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = marketplace_item_user_favorite_data.MarketplaceItemUserFavoriteData.jsonDecode(a1.value)
    end

    return v1
end

u601.descriptor = {
    name = "HydrationContent_MarketplaceBundleUserFavoriteEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.MarketplaceBundleUserFavoriteEntry",
}
u19.HydrationContent_MarketplaceBundleUserFavoriteEntry = u601

typeRegistry.default:register(u19.HydrationContent_MarketplaceBundleUserFavoriteEntry)

local u613 = {}
u613.__index = u613

function u613.new(a1) -- Line: 7982; upvalues: u613 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u613))
end

function u613:encode() -- Line: 7991; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u613.decode(a1)
    -- Line: 8013
    -- upvalues: u613 (val), proto (val), buy_robux_product_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u613.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buy_robux_product_data.BuyRobuxOneTimeProductData.decode(v4)
        end
    end

    return v6
end

function u613:jsonEncode() -- Line: 8066
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u613.jsonDecode(a1) -- Line: 8082; upvalues: u613 (val), buy_robux_product_data (val); types: a1: table
    local v1 = u613.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = buy_robux_product_data.BuyRobuxOneTimeProductData.jsonDecode(a1.value)
    end

    return v1
end

u613.descriptor = {
    name = "HydrationContent_BuyRobuxOneTimeProductEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxOneTimeProductEntry",
}
u19.HydrationContent_BuyRobuxOneTimeProductEntry = u613

typeRegistry.default:register(u19.HydrationContent_BuyRobuxOneTimeProductEntry)

local u625 = {}
u625.__index = u625

function u625.new(a1) -- Line: 8116; upvalues: u625 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u625))
end

function u625:encode() -- Line: 8128; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u625.decode(a1)
    -- Line: 8150
    -- upvalues: u625 (val), proto (val), buy_robux_product_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u625.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buy_robux_product_data.BuyRobuxSubscriptionProductData.decode(v4)
        end
    end

    return v6
end

function u625:jsonEncode() -- Line: 8203
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u625.jsonDecode(a1) -- Line: 8219; upvalues: u625 (val), buy_robux_product_data (val); types: a1: table
    local v1 = u625.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = buy_robux_product_data.BuyRobuxSubscriptionProductData.jsonDecode(a1.value)
    end

    return v1
end

u625.descriptor = {
    name = "HydrationContent_BuyRobuxSubscriptionProductEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxSubscriptionProductEntry",
}
u19.HydrationContent_BuyRobuxSubscriptionProductEntry = u625

typeRegistry.default:register(u19.HydrationContent_BuyRobuxSubscriptionProductEntry)

local u637 = {}
u637.__index = u637

function u637.new(a1) -- Line: 8253; upvalues: u637 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u637))
end

function u637:encode() -- Line: 8262; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u637.decode(a1)
    -- Line: 8284
    -- upvalues: u637 (val), proto (val), buy_robux_pending_transfer_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u637.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buy_robux_pending_transfer_data.BuyRobuxPendingTransferData.decode(v4)
        end
    end

    return v6
end

function u637:jsonEncode() -- Line: 8337
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u637.jsonDecode(a1)
    -- Line: 8353
    -- upvalues: u637 (val), buy_robux_pending_transfer_data (val)
    -- types: a1: table
    local v1 = u637.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = buy_robux_pending_transfer_data.BuyRobuxPendingTransferData.jsonDecode(a1.value)
    end

    return v1
end

u637.descriptor = {
    name = "HydrationContent_BuyRobuxPendingTransferEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxPendingTransferEntry",
}
u19.HydrationContent_BuyRobuxPendingTransferEntry = u637

typeRegistry.default:register(u19.HydrationContent_BuyRobuxPendingTransferEntry)

local u649 = {}
u649.__index = u649

function u649.new(a1) -- Line: 8386; upvalues: u649 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u649))
end

function u649:encode() -- Line: 8395; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u649.decode(a1)
    -- Line: 8415
    -- upvalues: u649 (val), proto (val), buy_robux_bonus_item_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u649.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buy_robux_bonus_item_data.BuyRobuxBonusItemData.decode(v4)
        end
    end

    return v6
end

function u649:jsonEncode() -- Line: 8466
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u649.jsonDecode(a1) -- Line: 8480; upvalues: u649 (val), buy_robux_bonus_item_data (val); types: a1: table
    local v1 = u649.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = buy_robux_bonus_item_data.BuyRobuxBonusItemData.jsonDecode(a1.value)
    end

    return v1
end

u649.descriptor = {
    name = "HydrationContent_BuyRobuxBonusItemEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.BuyRobuxBonusItemEntry",
}
u19.HydrationContent_BuyRobuxBonusItemEntry = u649

typeRegistry.default:register(u19.HydrationContent_BuyRobuxBonusItemEntry)

local u661 = {}
u661.__index = u661

function u661.new(a1) -- Line: 8513; upvalues: u661 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u661))
end

function u661:encode() -- Line: 8522; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u661.decode(a1)
    -- Line: 8544
    -- upvalues: u661 (val), proto (val), user_library_saved_state_data (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u661.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = user_library_saved_state_data.UserLibrarySavedStateData.decode(v4)
        end
    end

    return v6
end

function u661:jsonEncode() -- Line: 8597
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u661.jsonDecode(a1)
    -- Line: 8613
    -- upvalues: u661 (val), user_library_saved_state_data (val)
    -- types: a1: table
    local v1 = u661.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = user_library_saved_state_data.UserLibrarySavedStateData.jsonDecode(a1.value)
    end

    return v1
end

u661.descriptor = {
    name = "HydrationContent_UserLibrarySavedStateEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.UserLibrarySavedStateEntry",
}
u19.HydrationContent_UserLibrarySavedStateEntry = u661

typeRegistry.default:register(u19.HydrationContent_UserLibrarySavedStateEntry)

local u673 = {}
u673.__index = u673

function u673.new(a1) -- Line: 8646; upvalues: u673 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u673))
end

function u673:encode() -- Line: 8655; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u673.decode(a1) -- Line: 8675; upvalues: u673 (val), proto (val), vote_data (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u673.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = vote_data.VoteData.decode(v4)
        end
    end

    return v6
end

function u673:jsonEncode() -- Line: 8723
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u673.jsonDecode(a1) -- Line: 8737; upvalues: u673 (val), vote_data (val); types: a1: table
    local v1 = u673.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = vote_data.VoteData.jsonDecode(a1.value)
    end

    return v1
end

u673.descriptor = {
    name = "HydrationContent_GamePassVoteEntry",
    fullName = "roblox.apppageplatform.shared.v1beta1.GamePassVoteEntry",
}
u19.HydrationContent_GamePassVoteEntry = u673

typeRegistry.default:register(u19.HydrationContent_GamePassVoteEntry)

return {HydrationContent = u19.HydrationContent}