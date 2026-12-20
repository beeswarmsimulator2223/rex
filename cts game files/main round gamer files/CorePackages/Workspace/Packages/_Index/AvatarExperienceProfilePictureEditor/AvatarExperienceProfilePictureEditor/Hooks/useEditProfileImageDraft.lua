-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageDraft
-- Decompile time: 4.58 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local FFlagEditProfileFramesEnabled = (require(Parent.SharedFlags)).FFlagEditProfileFramesEnabled
local React = require(Parent.React)

require(AvatarExperienceProfilePictureEditor.Hooks.useUserAvatarConfigurations)

local Constants = require(AvatarExperienceProfilePictureEditor.Constants)

return function(a1)
    -- Line: 34
    -- upvalues: React (val), FFlagEditProfileFramesEnabled (val), Constants (val)
    -- types: a1: table
    local savedCloseupConfig = a1.savedCloseupConfig
    local savedFrameAssetId = a1.savedFrameAssetId
    local isSavedConfigLoading = a1.isSavedConfigLoading
    local showFrames = a1.showFrames
    local initialFrameAssetId = a1.initialFrameAssetId
    local initialFrameSelectionRequestId = a1.initialFrameSelectionRequestId
    local isInitialFrameSelectionLoading = a1.isInitialFrameSelectionLoading
    local isInitialFrameAvailable = a1.isInitialFrameAvailable
    local v1, u13 = React.useState(nil)
    local v2, u18 = React.useState(nil)
    local v3, u23 = React.useState(0)
    local v4, u28 = React.useState(1)
    local u32 = React.useRef(false)
    local u36 = React.useRef(false)
    local u40 = React.useRef(nil)
    local v5 = {savedCloseupConfig, savedFrameAssetId, isSavedConfigLoading, showFrames}
    local v6 = React.useCallback(
        function()
            -- Line: 53
            -- upvalues: isSavedConfigLoading (val), u13 (val), savedCloseupConfig (val), u23 (val), u28 (val)
            -- upvalues: FFlagEditProfileFramesEnabled (upval), showFrames (val), u18 (val), savedFrameAssetId (val)
            -- upvalues: Constants (upval)
            if isSavedConfigLoading then
                return
            end

            u13(savedCloseupConfig.emoteAssetId)
            u23(savedCloseupConfig.yRotDeg)
            u28(savedCloseupConfig.distanceScale)

            if FFlagEditProfileFramesEnabled and showFrames then
                u18(savedFrameAssetId or Constants.ProfileFrameNoneId)
                return
            end

            u18(nil)
        end,
        v5
    )
    local useEffect = React.useEffect
    local v7 = {
        savedCloseupConfig.emoteAssetId,
        savedCloseupConfig.yRotDeg,
        savedCloseupConfig.distanceScale,
        isSavedConfigLoading,
    }

    useEffect(
        function()
            -- Line: 76
            -- upvalues: u32 (val), isSavedConfigLoading (val), savedCloseupConfig (val), u13 (val), u23 (val)
            -- upvalues: u28 (val)
            if not u32.current and not isSavedConfigLoading then
                u32.current = true

                if savedCloseupConfig.emoteAssetId then
                    u13(savedCloseupConfig.emoteAssetId)
                end

                u23(savedCloseupConfig.yRotDeg)
                u28(savedCloseupConfig.distanceScale)
            end
        end,
        v7
    )

    v7 = {
        initialFrameAssetId,
        initialFrameSelectionRequestId,
        isInitialFrameSelectionLoading,
        isInitialFrameAvailable,
        savedFrameAssetId,
        isSavedConfigLoading,
        showFrames,
    }
    React.useEffect(
        function()
            -- Line: 96
            -- upvalues: initialFrameSelectionRequestId (val), u40 (val), FFlagEditProfileFramesEnabled (upval)
            -- upvalues: showFrames (val), u36 (val), isSavedConfigLoading (val), isInitialFrameSelectionLoading (val)
            -- upvalues: u18 (val), initialFrameAssetId (val), isInitialFrameAvailable (val), savedFrameAssetId (val)
            -- upvalues: Constants (upval)
            local v1 = false

            if initialFrameSelectionRequestId ~= nil then
                v1 = initialFrameSelectionRequestId ~= u40.current
            end

            if FFlagEditProfileFramesEnabled and showFrames then
                if u36.current and not v1 then
                    return
                end

                if not isSavedConfigLoading and not isInitialFrameSelectionLoading then
                    u36.current = true
                    u40.current = initialFrameSelectionRequestId

                    u18(if initialFrameAssetId == nil then savedFrameAssetId or Constants.ProfileFrameNoneId else if not isInitialFrameAvailable then savedFrameAssetId or Constants.ProfileFrameNoneId else initialFrameAssetId)
                end
            end
        end,
        v7
    )

    return {
        selectedEmoteId = v1,
        selectedFrameId = v2,
        yRotDeg = v3,
        distanceScale = v4,
        onSelectEmote = React.useCallback(
            function(a1) -- Line: 128; upvalues: u13 (val); types: a1: string
                u13(function(a1_2) -- Line: 129; upvalues: a1 (val)
                    if a1_2 == a1 then
                        return nil
                    end

                    return a1
                end)
            end,
            {}
        ),
        onSelectFrame = React.useCallback(
            function(a1) -- Line: 140; upvalues: u18 (val), Constants (upval); types: a1: string
                u18(function(a1_2) -- Line: 141; upvalues: a1 (val), Constants (upval)
                    if a1_2 == a1 then
                        return Constants.ProfileFrameNoneId
                    end

                    return a1
                end)
            end,
            {}
        ),
        onYRotDegChanged = u23,
        onDistanceScaleChanged = u28,
        clearSelectedEmote = React.useCallback(
            function() -- Line: 149; upvalues: u13 (val)
                u13(nil)
            end,
            {}
        ),
        resetFromSavedConfig = v6,
    }
end