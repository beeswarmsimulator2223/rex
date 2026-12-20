-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.createMusicSource
-- Decompile time: 6.33 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local MomentsCommon = require(Parent.MomentsCommon)
local Constants = require(MomentsCreation.Constants)

require(MomentsCreation.Types.Music)

local FFlagMomentsCreationSkipRecordingCodeFilter = require(MomentsCreation.Flags.FFlagMomentsCreationSkipRecordingCodeFilter)
local FFlagMomentsCreationMusicSkipMetadataFetch = require(MomentsCreation.Flags.FFlagMomentsCreationMusicSkipMetadataFetch)
local FFlagMomentsCreationAudioSearchV2SortType = require(MomentsCreation.Flags.FFlagMomentsCreationAudioSearchV2SortType)
local reportMusicSearchCounts = MomentsCommon.Analytics.reportMusicSearchCounts

local function formatMusic(a1)
    -- Line: 81
    -- upvalues: FFlagMomentsCreationSkipRecordingCodeFilter (val)
    -- types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = tonumber(j.AssetId)

        if v1 ~= nil then
            if FFlagMomentsCreationSkipRecordingCodeFilter or j.RecordingCode ~= nil then
                table.insert(
                    v2,
                    {
                        Artist = j.Artist,
                        AssetId = v1,
                        AudioType = j.AudioType,
                        Duration = j.Duration,
                        RecordingCode = j.RecordingCode,
                        Title = j.Title,
                    }
                )
            end
        end
    end

    return v2
end

local function formatSearchResults(a1) -- Line: 116; upvalues: Dash (val), Constants (val); types: a1: table
    local Id
    local v1 = {}
    local v2 = 0

    for i, j in a1 do
        Id = j.Id

        if Id ~= nil
            and not Dash.includes(Constants.SearchMusicCreatorDenylist, j.Creator.Id) then
            v2 = v2 + 1

            if j.Purchasable ~= false then
                table.insert(
                    v1,
                    {
                        Artist = j.Artist,
                        AssetId = Id,
                        AudioType = j.AudioType,
                        Duration = j.Duration,
                        Title = j.Title,
                    }
                )
            end
        end
    end

    return v1, v2
end

return function(a1)
    -- Line: 147
    -- upvalues: FFlagMomentsCreationMusicSkipMetadataFetch (val), FFlagMomentsCreationSkipRecordingCodeFilter (val)
    -- upvalues: formatSearchResults (val), Dash (val), Constants (val), formatMusic (val)
    -- upvalues: FFlagMomentsCreationAudioSearchV2SortType (val), reportMusicSearchCounts (val)
    -- types: a1: table?
    local function getAssetService() -- Line: 150; upvalues: a1 (val)
        return a1 or game:GetService("AssetService")
    end

    local function formatPage(a1, a2)
        -- Line: 155
        -- upvalues: FFlagMomentsCreationMusicSkipMetadataFetch (upval)
        -- upvalues: FFlagMomentsCreationSkipRecordingCodeFilter (upval), formatSearchResults (upval), Dash (upval)
        -- upvalues: Constants (upval), formatMusic (upval)
        -- types: a1: table, a2: table
        if FFlagMomentsCreationMusicSkipMetadataFetch and FFlagMomentsCreationSkipRecordingCodeFilter then
            return formatSearchResults(a2)
        end

        local v1 = {}

        for i, j in a2 do
            if not Dash.includes(Constants.SearchMusicCreatorDenylist, j.Creator.Id) then
                table.insert(v1, j.Id)
            end
        end

        local AudioMetadataAsync = if #v1 ~= 0 then a1:GetAudioMetadataAsync(v1) else {}

        return (formatMusic(AudioMetadataAsync)), #AudioMetadataAsync
    end

    return {
        searchMusic = function(a1_2, a2)
            -- Line: 179
            -- upvalues: a1 (val), FFlagMomentsCreationAudioSearchV2SortType (upval), formatPage (val)
            -- upvalues: reportMusicSearchCounts (upval)
            -- types: a1_2: string, a2: number
            local AssetService = a1

            if not AssetService then
                AssetService = game:GetService("AssetService")
            end

            local AudioSearchParams = Instance.new("AudioSearchParams")
            AudioSearchParams.SearchKeyword = a1_2
            AudioSearchParams.AudioSubType = Enum.AudioSubType.Music
            AudioSearchParams.MinDuration = a2

            if FFlagMomentsCreationAudioSearchV2SortType then
                pcall(function() -- Line: 198; upvalues: AudioSearchParams (val), a1_2 (val)
                    local AudioSortType = Enum.AudioSortType
                    local MostUsed = if a1_2 ~= "" then
                        AudioSortType.Relevance
                    else
                        AudioSortType.MostUsed
                    AudioSearchParams.SortType = MostUsed
                end)
            end

            local u24 = AssetService:SearchAudio(AudioSearchParams)
            local v1, v2 = formatPage(AssetService, u24:GetCurrentPage())

            reportMusicSearchCounts(
                v2,
                #v1,
                {queryPresent = a1_2 ~= ""}
            )

            return v1,
                {
                    isFinished = function() -- Line: 213; upvalues: u24 (val)
                        return u24.IsFinished == true
                    end,
                    nextPage = function() -- Line: 216; upvalues: u24 (val), formatPage (upval), AssetService (val)
                        u24:AdvanceToNextPageAsync()
                        return (formatPage(AssetService, u24:GetCurrentPage()))
                    end,
                }
        end,
        getMetadata = function(a1_2) -- Line: 224; upvalues: formatMusic (upval), a1 (val); types: a1_2: table
            return (formatMusic((a1 or game:GetService("AssetService")):GetAudioMetadataAsync(a1_2)))
        end,
    }
end