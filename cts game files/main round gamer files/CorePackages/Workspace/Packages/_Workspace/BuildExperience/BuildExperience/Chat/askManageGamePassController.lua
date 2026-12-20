-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.askManageGamePassController
-- Decompile time: 5.66 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local GamePassConfig = require(Parent.DataHydration.GamePassConfig)
local Promise = require(Parent.Promise)
local FFlagBuildExperienceManageMonetizationTool = (require(Parent.SharedFlags)).FFlagBuildExperienceManageMonetizationTool
local FFlagBuildExperienceGamePassRemoveFromInventory = require(Parent.SharedFlags).FFlagBuildExperienceGamePassRemoveFromInventory

require(script.Parent.chatTypes)
require(script.Parent.localToolOverlay)

local createManageGamePassStore = require(script.Parent.createManageGamePassStore)
local createMonetizationToolController = require(script.Parent.createMonetizationToolController)
local toolControllerUtils = require(script.Parent.toolControllerUtils)
local u50 = nil

local function getStore() -- Line: 27; upvalues: u50 (ref), createManageGamePassStore (val)
    if u50 == nil then
        u50 = createManageGamePassStore()
    end

    return u50
end

local u52 = {itemKind = "gamePass", resultKey = "gamePass"}
local gamePass = if not FFlagBuildExperienceManageMonetizationTool then
    CreatorAgentChat.StudioManageGamePassTool
else
    CreatorAgentChat.StudioManageMonetizationTool.forKind("gamePass")
u52.tool = gamePass

function u52.list(a1)
    -- Line: 40
    -- upvalues: u50 (ref), createManageGamePassStore (val), GamePassConfig (val), Promise (val)
    -- types: a1: number
    if u50 == nil then
        u50 = createManageGamePassStore()
    end

    return (u50.list(a1)):andThen(
        function(a1) -- Line: 41
            return {
                count = #a1.gamePasses,
                gamePasses = a1.gamePasses,
                nextPageToken = a1.nextPageToken,
                truncated = a1.isIncomplete == true,
            }
        end,
        function(a1) -- Line: 48; upvalues: GamePassConfig (upval), Promise (upval)
            if typeof(a1) == "table" and a1.code == GamePassConfig.INCOMPLETE_LIST_CODE then
                return {
                    truncated = true,
                    count = #a1.gamePasses,
                    gamePasses = a1.gamePasses,
                    nextPageToken = a1.nextPageToken,
                    truncatedReason = a1.message,
                }
            end

            return Promise.reject(a1)
        end
    )
end

function u52.mutate(a1, a2)
    -- Line: 61
    -- upvalues: toolControllerUtils (val), u50 (ref), createManageGamePassStore (val)
    -- upvalues: FFlagBuildExperienceGamePassRemoveFromInventory (val), Promise (val)
    -- types: a1: number
    if a2.action == "create" then
        return toolControllerUtils.withGeneratedImage(
            a2.imageAssetId,
            "The pass image could not be loaded. No game pass was created.",
            function(a1_2) -- Line: 66; upvalues: u50 (upval), createManageGamePassStore (upval), a1 (val), a2 (val)
                if u50 == nil then
                    u50 = createManageGamePassStore()
                end

                return u50.create(
                    a1,
                    {
                        isForSale = false,
                        name = a2.name,
                        description = a2.description,
                        priceInRobux = a2.priceInRobux,
                        imageFile = a1_2,
                    }
                )
            end
        )
    end

    if a2.action == "update" then
        return toolControllerUtils.withGeneratedImage(
            a2.imageAssetId,
            "The pass image could not be loaded. No changes were made.",
            function(a1_2) -- Line: 80; upvalues: u50 (upval), createManageGamePassStore (upval), a1 (val), a2 (val)
                if u50 == nil then
                    u50 = createManageGamePassStore()
                end

                return u50.update(
                    a1,
                    a2.gamePassId,
                    {
                        name = a2.name,
                        description = a2.description,
                        priceInRobux = a2.priceInRobux,
                        imageFile = a1_2,
                    }
                )
            end
        )
    end

    if a2.action == "activate" then
        if u50 == nil then
            u50 = createManageGamePassStore()
        end

        return u50.activate(a1, a2.gamePassId)
    end

    if a2.action == "deactivate" then
        if u50 == nil then
            u50 = createManageGamePassStore()
        end

        return u50.deactivate(a1, a2.gamePassId)
    end

    if FFlagBuildExperienceGamePassRemoveFromInventory and a2.action == "removeFromInventory" then
        if u50 == nil then
            u50 = createManageGamePassStore()
        end

        return u50.removeFromInventory(a1, a2.gamePassId)
    end

    return Promise.reject({errorMessage = ("Unsupported action '%s'."):format((tostring(a2.action)))})
end

function u52.itemIdOf(a1) -- Line: 98
    if a1.gamePassId ~= nil then
        return (tostring(a1.gamePassId))
    end

    return nil
end

function u52.cardFields(a1) -- Line: 101
    return {imageAssetId = a1.imageAssetId}
end

return function(a1, a2, a3, a4)
    -- Line: 106
    -- upvalues: createMonetizationToolController (val), u52 (val)
    -- types: a2: table
    return createMonetizationToolController(u52, a1, a2, a3, a4)
end