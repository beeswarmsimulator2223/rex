-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Features.InExperienceDetailsPrompt
-- Decompile time: 4.47 ms

local InExperienceDetailsPrompt = script:FindFirstAncestor("InExperienceDetailsPrompt")
local Parent = InExperienceDetailsPrompt.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Sheet = Foundation.Sheet
local useScaledValue = Foundation.Hooks.useScaledValue

require(Parent.DataHydration)

local InExperienceDetailsPromptErrorContent = require(InExperienceDetailsPrompt.Features.InExperienceDetailsPromptErrorContent)
local InExperienceDetailsPromptHeader = require(InExperienceDetailsPrompt.Features.InExperienceDetailsPromptHeader)
local InExperienceDetailsPromptContent = require(InExperienceDetailsPrompt.Features.InExperienceDetailsPromptContent)
local InExperienceDetailsPromptActions = require(InExperienceDetailsPrompt.Features.InExperienceDetailsPromptActions)
local FFlagLuaAppIedpOverlayAndNavigationFix = require(Parent.SharedFlags).FFlagLuaAppIedpOverlayAndNavigationFix
local FFlagLuaAppIedpFixPlayButton = (require(Parent.SharedFlags)).FFlagLuaAppIedpFixPlayButton

local function sheetChildren(a1)
    -- Line: 42
    -- upvalues: React (val), Sheet (val), InExperienceDetailsPromptErrorContent (val)
    -- upvalues: InExperienceDetailsPromptHeader (val), InExperienceDetailsPromptContent (val)
    -- upvalues: InExperienceDetailsPromptActions (val), FFlagLuaAppIedpFixPlayButton (val)
    -- types: a1: table
    if a1.errorType then
        return {
            Content = React.createElement(
                Sheet.Content,
                nil,
                {
                    ErrorContent = React.createElement(
                        InExperienceDetailsPromptErrorContent,
                        {errorType = a1.errorType}
                    ),
                }
            ),
        }
    end

    return {
        Header = React.createElement(
            InExperienceDetailsPromptHeader,
            {name = a1.name, imageUri = a1.imageUri, creator = a1.creator}
        ),
        Content = React.createElement(
            Sheet.Content,
            nil,
            {
                MainContent = React.createElement(
                    InExperienceDetailsPromptContent,
                    {ageRecommendation = a1.ageRecommendation, rating = a1.rating}
                ),
            }
        ),
        Actions = React.createElement(
            InExperienceDetailsPromptActions,
            {
                playability = a1.playability,
                onJoin = a1.onJoin,
                rootPlaceId = if not FFlagLuaAppIedpFixPlayButton then nil else a1.rootPlaceId,
                playabilityRetrievalStatus = a1.playabilityRetrievalStatus,
            }
        ),
    }
end

return function(a1)
    -- Line: 74
    -- upvalues: useScaledValue (val), React (val), Sheet (val), FFlagLuaAppIedpOverlayAndNavigationFix (val)
    -- upvalues: sheetChildren (val)
    -- types: a1: table
    return React.createElement(
        Sheet.Root,
        {
            preferCenterSheet = true,
            ref = a1.focusRootRef,
            sheetRef = if not FFlagLuaAppIedpOverlayAndNavigationFix then nil else a1.sheetRef,
            snapPoints = {(useScaledValue(260))},
            onClose = a1.onClose,
        },
        (sheetChildren(a1))
    )
end