-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.useCaptureToChat
-- Decompile time: 2.30 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceInGameShellComposer = (require(Parent.SharedFlags)).FFlagBuildExperienceInGameShellComposer
local useLocalization = Localization.Hooks.useLocalization

return function(a1, a2)
    -- Line: 29
    -- upvalues: React (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val)
    -- types: a1: function, a2: function?
    local v1, u6 = React.useState(nil)
    local u11 = useLocalization({addImages = LocalizationStrings.CHAT_CAPTURE_GALLERY_TITLE})
    local useCallback = React.useCallback
    local v2 = {a1, a2, u11.addImages}
    local v3 = useCallback(
        function() -- Line: 35; upvalues: a2 (val), u11 (val), u6 (val), a1 (val)
            a2({
                toastAction = {
                    text = u11.addImages,
                    onActivated = function(a1_2) -- Line: 39; upvalues: u6 (upval), a1 (upval)
                        u6(a1_2)
                        a1()
                    end,
                },
            })
        end,
        v2
    )
    local v4 = React.useCallback(
        function() -- Line: 46; upvalues: u6 (val)
            u6(nil)
        end,
        {}
    )
    v2 = {
        captureToAttach = v1,
        onCaptureActivated = if a2 == nil then nil else v3,
        onCaptureAttached = v4,
    }

    if FFlagBuildExperienceInGameShellComposer then
        local useCallback_3 = React.useCallback
        local v5 = {a2, u11.addImages}
        local v6 = useCallback_3(
            function() -- Line: 56; upvalues: a2 (val), u11 (val), u6 (val)
                a2({toastAction = {autoActivate = true, text = u11.addImages, onActivated = u6}})
            end,
            v5
        )

        if a2 ~= nil then
            v2.onAutoAttachCaptureActivated = v6
        end
    end

    return v2
end