-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation
-- Decompile time: 2.34 ms

local Constants = require(script.Constants)
local Enums = require(script.Enums)
local Stores = require(script.Stores)
local CreationFlowScreen = require(script.Components.CreationFlowScreen)

require(script.Enums.CreationFlowState)

local CreationFlowLocalization = require(script.Enums.CreationFlowLocalization)
require(script.Enums.DialogType)
require(script.Enums.DragHandle)

local makePostMetadata = require(script.Utils.makePostMetadata)
local publishMomentWithUpload = require(script.Upload.publishMomentWithUpload)
local isTextFiltered = require(script.Moderation.isTextFiltered)

return {
    Constants = Constants,
    Enums = Enums,
    CreationFlowLocalization = CreationFlowLocalization,
    Stores = Stores,
    CreationFlowScreen = CreationFlowScreen,
    publishMomentWithUpload = publishMomentWithUpload,
    beginCreationFlow = function(a1) -- Line: 24; types: a1: string
        require(script.Analytics.beginCreationFlow)(a1)
    end,
    publishMomentWithTags = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 28
        -- types: a3: string, a4: string?, a5: number?, a6: boolean?, a7: function?
        return require(script.Upload.publishMomentWithTags)(a1, a2, a3, a4, a5, a6, a7)
    end,
    registerAnalyticsListener = function(a1) -- Line: 52; types: a1: function
        return require(script.Analytics.hostAnalyticsListener).register(a1)
    end,
    resetCreationFlow = function(a1) -- Line: 48
        return require(script.resetCreationFlow)(a1)
    end,
    isTextFiltered = isTextFiltered,
    makePostMetadata = makePostMetadata,
    ["jest.config"] = script["jest.config"],
}