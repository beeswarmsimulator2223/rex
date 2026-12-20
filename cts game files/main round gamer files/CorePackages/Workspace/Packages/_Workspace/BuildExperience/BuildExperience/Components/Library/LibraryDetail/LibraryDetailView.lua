-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryDetail.LibraryDetailView
-- Decompile time: 18.64 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ChatActions = require(BuildExperience.Components.Chat.ChatActions)
local FFlagBuildExperiencePromptQueue = require(BuildExperience.Flags.FFlagBuildExperiencePromptQueue)
local AnswerFormContainer = require(BuildExperience.Components.AnswerForm.AnswerFormContainer)

require(BuildExperience.Components.Chat.ChatComposer)

local chatTypes = require(BuildExperience.Chat.chatTypes)
local LibraryTypes = require(BuildExperience.Components.Library.LibraryTypes)
local ModelViewport = require(BuildExperience.Components.Library.ModelViewport)
local LibraryAudioPlayerContainer = require(BuildExperience.Components.Library.LibraryAudioPlayer.LibraryAudioPlayerContainer)
local useHardwareInsets = require(BuildExperience.Components.ChatSheet.useHardwareInsets)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildLibraryAttachPhotosAndFiles = require(BuildExperience.Flags.FFlagBuildLibraryAttachPhotosAndFiles)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local View = Foundation.View
local Radius = Foundation.Enums.Radius

local function isRemovableOnDetail(a1) -- Line: 36; upvalues: LibraryTypes (val), chatTypes (val)
    return not LibraryTypes.isResourceUri(chatTypes.getResourceAttachmentUri(a1))
end

return function(a1)
    -- Line: 57
    -- upvalues: useHardwareInsets (val), Foundation (val), React (val), FFlagBuildExperienceLibrary (val)
    -- upvalues: FFlagBuildLibraryAttachPhotosAndFiles (val), isRemovableOnDetail (val)
    -- upvalues: FFlagBuildExperiencePromptQueue (val), View (val), ModelViewport (val), Text (val), Image (val)
    -- upvalues: ScrollView (val), LibraryAudioPlayerContainer (val), Skeleton (val), Radius (val)
    -- upvalues: AnswerFormContainer (val), ChatActions (val)
    -- types: a1: table
    local createElement_6, createElement_7, v1, v2, v3, v4
    local bottom = useHardwareInsets().bottom
    local u8 = Foundation.Hooks.useScaledValue(400)
    local v5, u13 = React.useBinding(0)
    local v6, u18 = React.useState(false)
    local v7 = React.useCallback(
        function(a1) -- Line: 62; upvalues: u18 (val); types: a1: userdata
            u18(a1.AbsoluteSize.Y < 400)
        end,
        {}
    )
    local u27 = React.useRef(nil)
    local u32 = if a1.chatActions == nil then nil else table.clone(a1.chatActions)

    if u32 ~= nil then
        u32.textBoxRef = u27
        u32.allowsTypingWhileResponding = true

        if FFlagBuildExperienceLibrary then
            if not FFlagBuildLibraryAttachPhotosAndFiles then
                u32.onRemoveResourceAttachment = nil
            else
                u32.isResourceAttachmentRemovable = isRemovableOnDetail
            end
        end

        local onSend = u32.onSend

        function u32.onSend()
            -- Line: 79
            -- upvalues: onSend (val), u32 (val), FFlagBuildExperiencePromptQueue (upval), u27 (val)
            local v1 = onSend()
            local promptQueue = u32.promptQueue
            local v2 = FFlagBuildExperiencePromptQueue

            if v2 then
                v2 = false

                if promptQueue ~= nil then
                    v2 = false

                    if promptQueue.wasLastSendQueued ~= nil then
                        v2 = promptQueue.wasLastSendQueued()
                    end
                end
            end

            if v1 and not v2 and u27.current ~= nil then
                u27.current.releaseFocus()
            end

            return v1
        end
    end

    local v8 = false

    if a1.isActive ~= false then
        v8 = false

        if u32 ~= nil then
            v8 = u32.answerForm ~= nil
        end
    end

    local liveModel = a1.liveModel
    local displayName = if liveModel == nil then a1.modelName or "" else liveModel.displayName

    if a1.status ~= "Ready" then
        if a1.status ~= "Ready" or a1.image == nil then
            if a1.status ~= "Ready" then
                v1 = if a1.status ~= "Failed" then
                    React.createElement(
                        View,
                        {
                            tag = "col align-x-center gap-large size-full-0 auto-y padding-y-xlarge",
                            testId = "Library.Preview.Skeleton",
                        },
                        {
                            Preview = React.createElement(
                                Skeleton,
                                {
                                    Size = UDim2.fromOffset(320, 320),
                                    radius = Radius.Medium,
                                }
                            ),
                        }
                    )
                else
                    React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
                            Text = a1.unavailableText,
                        }
                    )
            elseif a1.soundId ~= nil then
                createElement_6 = React.createElement
                v2 = {
                    tag = "size-full clip",
                    testId = "Library.Preview.Sound",
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.fromOffset(0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                    },
                    onAbsoluteSizeChanged = v7,
                }
                v3 = {}
                createElement_7 = React.createElement
                v4 = {}
                v4[a1.soundId] = (React.createElement(
                    LibraryAudioPlayerContainer,
                    {
                        soundId = a1.soundId,
                        unavailableText = a1.unavailableText,
                        soundLabel = a1.soundLabel,
                        title = displayName,
                        isActive = a1.isActive,
                        isCompact = v6,
                    }
                ))
                v3.Content = createElement_7(
                    View,
                    {
                        tag = "col align-x-center align-y-center size-full auto-y padding-x-large padding-y-medium",
                    },
                    v4
                )
                v1 = createElement_6(ScrollView, v2, v3)
            else
                v1 = if a1.status ~= "Failed" then
                    React.createElement(
                        View,
                        {
                            tag = "col align-x-center gap-large size-full-0 auto-y padding-y-xlarge",
                            testId = "Library.Preview.Skeleton",
                        },
                        {
                            Preview = React.createElement(
                                Skeleton,
                                {
                                    Size = UDim2.fromOffset(320, 320),
                                    radius = Radius.Medium,
                                }
                            ),
                        }
                    )
                else
                    React.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
                            Text = a1.unavailableText,
                        }
                    )
            end
        else
            v1 = if not a1.imageLoadFailed then
                React.createElement(
                    Image,
                    {
                        tag = "size-full",
                        testId = "Library.Preview.Image",
                        Image = a1.image,
                        onLoaded = a1.onImageLoaded,
                        ScaleType = Enum.ScaleType.Fit,
                    }
                )
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
                        Text = a1.unavailableText,
                    }
                )
        end
    elseif liveModel ~= nil then
        v1 = React.createElement(
            View,
            {tag = "col size-full clip", testId = "Library.Preview.ModelRegion"},
            {
                Viewport = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "fill size-full-0 clip",
                        testId = "Library.Preview.ViewportRegion",
                    },
                    {
                        Model = React.createElement(
                            ModelViewport,
                            {
                                backgroundTransparency = 1,
                                cameraDistanceScale = 1.25,
                                testId = "Library.Preview.Model",
                                model = liveModel.model,
                                size = UDim2.fromScale(1, 1),
                                isInteractive = a1.isActive ~= false,
                                unavailableText = a1.unavailableText,
                            }
                        ),
                    }
                ),
            }
        )
    elseif a1.status ~= "Ready" or a1.image == nil then
        if a1.status ~= "Ready" then
            v1 = if a1.status ~= "Failed" then
                React.createElement(
                    View,
                    {
                        tag = "col align-x-center gap-large size-full-0 auto-y padding-y-xlarge",
                        testId = "Library.Preview.Skeleton",
                    },
                    {
                        Preview = React.createElement(
                            Skeleton,
                            {Size = UDim2.fromOffset(320, 320), radius = Radius.Medium}
                        ),
                    }
                )
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
                        Text = a1.unavailableText,
                    }
                )
        elseif a1.soundId ~= nil then
            createElement_6 = React.createElement
            v2 = {
                tag = "size-full clip",
                testId = "Library.Preview.Sound",
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.fromOffset(0, 0),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
                onAbsoluteSizeChanged = v7,
            }
            v3 = {}
            createElement_7 = React.createElement
            v4 = {}
            v4[a1.soundId] = (React.createElement(
                LibraryAudioPlayerContainer,
                {
                    soundId = a1.soundId,
                    unavailableText = a1.unavailableText,
                    soundLabel = a1.soundLabel,
                    title = displayName,
                    isActive = a1.isActive,
                    isCompact = v6,
                }
            ))
            v3.Content = createElement_7(
                View,
                {
                    tag = "col align-x-center align-y-center size-full auto-y padding-x-large padding-y-medium",
                },
                v4
            )
            v1 = createElement_6(ScrollView, v2, v3)
        else
            v1 = if a1.status ~= "Failed" then
                React.createElement(
                    View,
                    {
                        tag = "col align-x-center gap-large size-full-0 auto-y padding-y-xlarge",
                        testId = "Library.Preview.Skeleton",
                    },
                    {
                        Preview = React.createElement(
                            Skeleton,
                            {Size = UDim2.fromOffset(320, 320), radius = Radius.Medium}
                        ),
                    }
                )
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
                        Text = a1.unavailableText,
                    }
                )
        end
    else
        v1 = if not a1.imageLoadFailed then
            React.createElement(
                Image,
                {
                    tag = "size-full",
                    testId = "Library.Preview.Image",
                    Image = a1.image,
                    onLoaded = a1.onImageLoaded,
                    ScaleType = Enum.ScaleType.Fit,
                }
            )
        else
            React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y padding-large text-body-medium text-align-x-center content-default",
                    Text = a1.unavailableText,
                }
            )
    end

    local createElement_12 = React.createElement
    v2 = {tag = "col size-full", testId = "Library.Preview"}
    v2.onAbsolutePositionChanged = a1.onPageMetricsChanged
    v2.onAbsoluteSizeChanged = a1.onPageMetricsChanged
    v2.padding = {bottom = UDim.new(0, (math.max(a1.keyboardOverlap or 0, bottom)))}
    v3 = {
        Content = React.createElement(
            View,
            {LayoutOrder = 1, tag = "fill size-full-0"},
            {Body = v1}
        ),
    }
    v3.Description = if a1.description == nil or a1.status ~= "Ready" then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "col size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge padding-top-medium",
            },
            {
                Text = React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-muted",
                        testId = "Library.Preview.Description",
                        Text = a1.description,
                    }
                ),
            }
        )
    v3.AnswerForm = if not v8 then
        nil
    else
        React.createElement(
            ScrollView,
            {
                LayoutOrder = 3,
                tag = "shrink size-full-0 padding-x-medium",
                testId = "Library.Preview.AnswerFormScroll",
                Size = v5:map(function(a1) -- Line: 211; upvalues: u8 (val); types: a1: number
                    return UDim2.new(1, 0, 0, (math.min(a1, u8)))
                end),
                onAbsoluteCanvasSizeChanged = function(a1) -- Line: 214; upvalues: u13 (val); types: a1: userdata
                    u13(a1.AbsoluteCanvasSize.Y)
                end,
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
            },
            React.createElement(
                AnswerFormContainer,
                {
                    state = u32.answerForm,
                    actions = u32.localToolActions,
                    onSubmitText = u32.onSubmitAnswerText,
                    onStop = u32.onStop,
                    errorText = u32.composerErrorText,
                    isReadOnly = u32.isReadOnly,
                }
            )
        )
    v3.Composer = if u32 == nil or a1.isActive == false or v8 then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 3,
                tag = "col size-full-0 auto-y padding-x-medium padding-bottom-medium",
                testId = "Library.Preview.Composer",
            },
            {Actions = React.createElement(ChatActions, u32)}
        )

    return (createElement_12(View, v2, v3))
end