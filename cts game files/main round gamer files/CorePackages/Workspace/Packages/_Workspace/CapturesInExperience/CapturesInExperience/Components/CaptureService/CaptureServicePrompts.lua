-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.CaptureServicePrompts
-- Decompile time: 3.32 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Constants = require(Parent_2.Constants)
local PromptConnections = require(Parent_2.Components.CaptureService.PromptConnections)
local PromptType = require(Parent_2.Enums.PromptType)
local SaveCapturesPrompt = require(Parent_2.Components.CaptureService.SaveCapturesPrompt)
local ShareCapturePrompt = require(Parent_2.Components.CaptureService.ShareCapturePrompt)
local CapturePermissionsPromptV2 = require(Parent_2.Components.CaptureService.CapturePermissionsPromptV2)

require(Parent_2.Types)

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local u44 = {
    [PromptType.SaveCaptures] = SaveCapturesPrompt,
    [PromptType.ShareCapture] = ShareCapturePrompt,
}

if game:GetEngineFeature("CaptureServiceGalleryPermissionPrompt") then
    u44[PromptType.CapturePermissions] = CapturePermissionsPromptV2
end

return function(a1)
    -- Line: 30
    -- upvalues: useSelector (val), Constants (val), u44 (val), React (val), PromptConnections (val)
    -- types: a1: table
    local v1 = useSelector(function(a1) -- Line: 31; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Prompts[1]
    end)
    local PromptData = v1 and v1.PromptData
    local PromptId = v1 and v1.PromptId
    local PromptType = v1 and v1.PromptType
    local v2 = nil

    if PromptType then
        local v3 = u44[PromptType]

        if not v3 then
            error((("Unexpected prompt type: %*!"):format(PromptType)))
        else
            v2 = React.createElement(
                v3,
                {promptData = PromptData, promptId = PromptId}
            )
        end
    end

    return React.createElement(
        React.Fragment,
        {},
        {PromptConnections = React.createElement(PromptConnections), Prompt = v2}
    )
end