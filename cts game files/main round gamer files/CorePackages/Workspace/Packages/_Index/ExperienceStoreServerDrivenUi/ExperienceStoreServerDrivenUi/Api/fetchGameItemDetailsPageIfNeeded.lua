-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Api.fetchGameItemDetailsPageIfNeeded
-- Decompile time: 3.50 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataHydration = require(Parent.DataHydration)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local getGameItemDetailsUrl = require(ExperienceStoreServerDrivenUi.Api.getGameItemDetailsUrl)
local getGameItemDetailsPageKey = require(ExperienceStoreServerDrivenUi.Utils.getGameItemDetailsPageKey)
local reportMissingGameItemFields = require(ExperienceStoreServerDrivenUi.Utils.reportMissingGameItemFields)
local FStringDebugGameItemDetailsMockPageIdentifier = require(ExperienceStoreServerDrivenUi.Flags.FStringDebugGameItemDetailsMockPageIdentifier)
local FFlagSduiToggleGamePassVote = (require(Parent.SharedFlags)).FFlagSduiToggleGamePassVote

local function markGamePassVoteUnavailableIfMissing(a1, a2)
    -- Line: 28
    -- upvalues: GameItemType (val), DataHydration (val)
    -- types: a2: table?
    if a1.itemType ~= GameItemType.GamePass then
        return
    end

    local hydration_data = if not a2 then nil else a2.hydration_data
    local gamePassVote = if not hydration_data then nil else hydration_data.gamePassVote

    if gamePassVote == nil or gamePassVote[a1.itemId] == nil then
        DataHydration.Game.getGamePassVoteStore(false).markGamePassVoteUnavailable(a1.itemId)
    end
end

return function(a1, a2, a3)
    -- Line: 39
    -- upvalues: Parent (val), getSduiApiStore (val), FStringDebugGameItemDetailsMockPageIdentifier (val)
    -- upvalues: SduiResponseType (val), getGameItemDetailsUrl (val), AppPage (val), getGameItemDetailsPageKey (val)
    -- upvalues: reportMissingGameItemFields (val), FFlagSduiToggleGamePassVote (val), GameItemType (val)
    -- upvalues: DataHydration (val)
    -- types: a3: boolean?
    local game_item_details_page = require(Parent.ServiceContractsProto).apppageplatform.devstore.game_item_details_page
    local fetchIfNeeded = getSduiApiStore().fetchIfNeeded
    local v1 = {}
    local ProtobufJson = if FStringDebugGameItemDetailsMockPageIdentifier == "" then
        SduiResponseType.Protobuf
    else
        SduiResponseType.ProtobufJson
    v1.responseType = ProtobufJson
    v1.url = getGameItemDetailsUrl(a1)
    v1.surfaceKey = AppPage.GameItemDetails
    v1.configKey = getGameItemDetailsPageKey(a1.itemType, a1.itemId)
    v1.loadTimer = a2
    v1.apiProto = game_item_details_page.GameItemDetailsPageResponse

    function v1.onSuccess(a1_2, a2)
        -- Line: 55
        -- upvalues: reportMissingGameItemFields (upval), a1 (val), FFlagSduiToggleGamePassVote (upval)
        -- upvalues: GameItemType (upval), DataHydration (upval)
        reportMissingGameItemFields(a1, a2)

        if FFlagSduiToggleGamePassVote then
            local v1 = a1

            if v1.itemType ~= GameItemType.GamePass then
                return
            end

            local hydration_data = if not a2 then nil else a2.hydration_data
            local gamePassVote = if not hydration_data then nil else hydration_data.gamePassVote

            if gamePassVote == nil or gamePassVote[v1.itemId] == nil then
                DataHydration.Game.getGamePassVoteStore(false).markGamePassVoteUnavailable(v1.itemId)
            end
        end
    end

    return fetchIfNeeded(v1, a3)
end