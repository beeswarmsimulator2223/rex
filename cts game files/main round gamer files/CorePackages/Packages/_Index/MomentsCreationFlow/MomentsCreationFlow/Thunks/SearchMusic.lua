-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Thunks.SearchMusic
-- Decompile time: 2.59 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local AssetService = game:GetService("AssetService")
local Dash = require(Parent.Dash)

require(Parent.MomentsCommon)

local CreationFlowMusicInfoRetrieved = require(MomentsCreationFlow.Actions.CreationFlowMusicInfoRetrieved)
local MusicSearchRetrieved = require(MomentsCreationFlow.Actions.MusicSearchRetrieved)
local Constants = require(MomentsCreationFlow.Constants)

local function filterCreator(a1) -- Line: 18; upvalues: Dash (val), Constants (val)
    return not Dash.includes(Constants.SearchMusicCreatorFilter, a1.Creator.Id)
end

local function filterRecordingCode(a1) -- Line: 22
    return a1.RecordingCode ~= nil
end

local function formatMusic(a1) -- Line: 26; types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        if v.Id ~= nil then
            v1[v.Id] = {
                Artist = v.Artist,
                AssetId = v.Id,
                AudioType = v.AudioType,
                Duration = v.Duration,
                RecordingCode = v.RecordingCode,
                Title = v.Title,
            }
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 45
    -- upvalues: AssetService (val), Dash (val), filterCreator (val), filterRecordingCode (val)
    -- upvalues: CreationFlowMusicInfoRetrieved (val), formatMusic (val), MusicSearchRetrieved (val)
    return function(a1_2)
        -- Line: 46
        -- upvalues: a1 (val), a2 (val), AssetService (upval), Dash (upval), filterCreator (upval)
        -- upvalues: filterRecordingCode (upval), CreationFlowMusicInfoRetrieved (upval), formatMusic (upval)
        -- upvalues: MusicSearchRetrieved (upval)
        local AudioSearchParams = Instance.new("AudioSearchParams")
        AudioSearchParams.SearchKeyword = a1
        AudioSearchParams.AudioSubType = Enum.AudioSubType.Music
        AudioSearchParams.MinDuration = a2 or 30

        task.spawn(function()
            -- Line: 52
            -- upvalues: AssetService (upval), AudioSearchParams (val), Dash (upval), filterCreator (upval)
            -- upvalues: filterRecordingCode (upval), a1_2 (val), CreationFlowMusicInfoRetrieved (upval)
            -- upvalues: formatMusic (upval), MusicSearchRetrieved (upval)
            local success, err = pcall(function()
                -- Line: 53
                -- upvalues: AssetService (upval), AudioSearchParams (upval)
                return AssetService:SearchAudio(AudioSearchParams)
            end)

            if not success then
                warn("Failed to retrieve musics: " .. err)
                return
            end

            local CurrentPage = err:GetCurrentPage()
            local v1 = Dash.filter(CurrentPage, filterCreator)
            local v2 = Dash.map(
                v1,
                function(a1) -- Line: 65
                    return a1.Id
                end
            )
            local AudioMetadataAsync = AssetService:GetAudioMetadataAsync(v2)
            local v3 = Dash.filter(AudioMetadataAsync, filterRecordingCode)

            a1_2:dispatch((CreationFlowMusicInfoRetrieved((formatMusic(v3)))))

            a1_2:dispatch(
                (MusicSearchRetrieved(
                    (Dash.map(
                        v3,
                        function(a1) -- Line: 72
                            return (tonumber(a1.AssetId))
                        end
                    ))
                ))
            )
        end)
    end
end