-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.Thunks.setIsPresetTrayOpen
-- Decompile time: 8.62 ms

local HttpService = game:GetService("HttpService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local ExpChatOpenExpressionTrayExperimentation = require(Parent.SocialExperiments).ExpChatOpenExpressionTrayExperimentation
local Constants = require(ExpChat.PresetChat.Constants)

require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

local FFlagExpChatOpenExpressionTrayExposure = require(ExpChat.Flags.FFlagExpChatOpenExpressionTrayExposure)
local FFlagExpChatPresetTrayDismissAnalytics = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local emojiUnicodeToId = require(ExpChat.PresetChat.emojiUnicodeToId)

local function buildPresetTrayItems(a1, a2, a3)
    -- Line: 20
    -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (val)
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val), emojiUnicodeToId (val)
    -- types: a1: table
    local contents, name, name_2, presetId, v1, v2, v3, v4, v5
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9, v10 = a3, a2

    for i, j in a1, v7, v8 do
        if not FFlagExpChatPresetTrayDismissAnalytics then
            v1 = nil
            v2 = nil

            for k, n in j.categories, v1, v2 do
                name = n.name or n.categoryId
                contents = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                    n.messages
                else
                    n.contents
                v3 = nil
                v4 = nil

                for m, i5 in contents, v3, v4 do
                    if FFlagExpChatPresetTrayDismissAnalytics then
                        presetId = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
                            or not (i5.kind == "Emoji") then
                            i5.presetId
                        else
                            emojiUnicodeToId(i5.unicode)
                        v5 = {category = name}
                        name_2 = j.name or j.categoryGroupId
                        v5.tab = name_2
                        v5.preset_id = presetId
                        v5.index = m - 1
                        v5.click = math.min(v10[presetId] or 0, 1)

                        table.insert(v6, v5)
                    elseif not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint or i5.kind ~= "Emoji" then
                        table.insert(
                            v6,
                            {
                                category = name,
                                preset_id = i5.presetId,
                                index = m - 1,
                                click = v10[i5.presetId] or 0,
                            }
                        )
                    else
                        table.insert(
                            v6,
                            {
                                category = name,
                                emote_id = i5.emoteId,
                                index = m - 1,
                                click = v10[i5.emoteId] or 0,
                            }
                        )
                    end
                end
            end
        elseif v9[j.categoryGroupId] then
            v1 = nil
            v2 = nil

            for i6, i7 in j.categories, v1, v2 do
                name = i7.name or i7.categoryId
                contents = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                    i7.messages
                else
                    i7.contents
                v3 = nil
                v4 = nil

                for i8, i9 in contents, v3, v4 do
                    if FFlagExpChatPresetTrayDismissAnalytics then
                        presetId = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
                            or not (i9.kind == "Emoji") then
                            i9.presetId
                        else
                            emojiUnicodeToId(i9.unicode)
                        v5 = {category = name}
                        name_2 = j.name or j.categoryGroupId
                        v5.tab = name_2
                        v5.preset_id = presetId
                        v5.index = i8 - 1
                        v5.click = math.min(v10[presetId] or 0, 1)

                        table.insert(v6, v5)
                    elseif not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint or i9.kind ~= "Emoji" then
                        table.insert(
                            v6,
                            {
                                category = name,
                                preset_id = i9.presetId,
                                index = i8 - 1,
                                click = v10[i9.presetId] or 0,
                            }
                        )
                    else
                        table.insert(
                            v6,
                            {
                                category = name,
                                emote_id = i9.emoteId,
                                index = i8 - 1,
                                click = v10[i9.emoteId] or 0,
                            }
                        )
                    end
                end
            end
        end
    end

    return v6
end

return function(a1, a2)
    -- Line: 67
    -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (val), FFlagExpChatOpenExpressionTrayExposure (val)
    -- upvalues: ExpChatOpenExpressionTrayExperimentation (val), ExpChatShared (val), Constants (val), HttpService (val)
    -- upvalues: buildPresetTrayItems (val)
    -- types: a2: boolean
    if a2 == a1.getIsTrayOpen(false) then
        return
    end

    if FFlagExpChatPresetTrayDismissAnalytics and a2 then
        a1.setPresetClickCounts({})
        a1.setViewedGroupIds({})
    end

    a1.setIsTrayOpen(a2)

    if FFlagExpChatOpenExpressionTrayExposure and a2 then
        ExpChatOpenExpressionTrayExperimentation.logExposure()
    end

    if a2 then
        ExpChatShared.Analytics:TelemetryLogEvent(
            ExpChatShared.Analytics.ExpChatPresetActionConfig,
            {
                event_type = Constants.Analytics.EventTypes.Show,
                component = Constants.Analytics.Components.PresetTray,
            },
            ExpChatShared.Analytics.DefaultStandardizedFields
        )
        return
    end

    ExpChatShared.Analytics:TelemetryLogEvent(
        ExpChatShared.Analytics.ExpChatPresetActionConfig,
        {
            event_type = Constants.Analytics.EventTypes.Dismiss,
            component = Constants.Analytics.Components.PresetTray,
            preset_items = HttpService:JSONEncode((buildPresetTrayItems(a1.getCategoryGroups(false), a1.getPresetClickCounts(false), (a1.getViewedGroupIds(false))))),
        },
        ExpChatShared.Analytics.DefaultStandardizedFields
    )
end