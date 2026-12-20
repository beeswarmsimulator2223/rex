-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportSubmitDialog
-- Decompile time: 17.96 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local Parent = InGameAssetReporting.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local DsaIllegalContentReporting = require(Parent.DsaIllegalContentReporting)
local isShowUKOSAIllegalContentReportingLink = DsaIllegalContentReporting.isShowUKOSAIllegalContentReportingLink
local OSAReportLink = DsaIllegalContentReporting.OSAReportLink
local useLocalization = Localization.Hooks.useLocalization
local DefaultDualDropdownDialog = require(Parent.GenericAbuseReporting.DefaultDualDropdownDialog)
local DefaultDualDropdownDialogV2 = require(Parent.GenericAbuseReporting.DefaultDualDropdownDialogV2)
local Constants = require(InGameAssetReporting.InGameAssetReportUI.Resources.Constants)
local getPreselectedSurfaceValue = require(InGameAssetReporting.Utility.getPreselectedSurfaceValue)

require(InGameAssetReporting.Analysis.SceneAnalysis)

local FFlagPrefillPreciseSelectionChoices = require(Parent.SharedFlags).FFlagPrefillPreciseSelectionChoices
local FFlagGenericAbuseReportingGranularExports = require(Parent.SharedFlags).FFlagGenericAbuseReportingGranularExports
local FFlagDropUnroutableMultiReportOptions = (require(Parent.SharedFlags)).FFlagDropUnroutableMultiReportOptions

return function(a1)
    -- Line: 37
    -- upvalues: FFlagPrefillPreciseSelectionChoices (val), useLocalization (val), getPreselectedSurfaceValue (val)
    -- upvalues: React (val), Constants (val), FFlagDropUnroutableMultiReportOptions (val)
    -- upvalues: DefaultDualDropdownDialogV2 (val), DefaultDualDropdownDialog (val)
    -- upvalues: FFlagGenericAbuseReportingGranularExports (val), isShowUKOSAIllegalContentReportingLink (val)
    -- upvalues: View (val), OSAReportLink (val)
    -- types: a1: table
    local u6 = nil

    if FFlagPrefillPreciseSelectionChoices then
        u6 = useLocalization({
            title = "Feature.ReportAbuse.Title.SelectInSceneFinishYourReport",
            problemBullying = "Feature.ReportAbuse.Problem.Bullying",
            problemBullyingDesc = "Feature.ReportAbuse.ProblemDescription.Bullying",
            problemCheating = "Feature.ReportAbuse.Problem.Cheating",
            problemCheatingDesc = "Feature.ReportAbuse.ProblemDescription.Cheating",
            problemDating = "Feature.ReportAbuse.Problem.Dating",
            problemDatingDesc = "Feature.ReportAbuse.ProblemDescription.Dating",
            problemHate = "Feature.ReportAbuse.Problem.Hate",
            problemHateDesc = "Feature.ReportAbuse.ProblemDescription.Hate",
            problemLinks = "Feature.ReportAbuse.Problem.Links",
            problemLinksDesc = "Feature.ReportAbuse.ProblemDescription.Links",
            problemPersonal = "Feature.ReportAbuse.Problem.Personal",
            problemPersonalDesc = "Feature.ReportAbuse.ProblemDescription.Personal",
            problemScamming = "Feature.ReportAbuse.Problem.Scamming",
            problemScammingDesc = "Feature.ReportAbuse.ProblemDescription.Scamming",
            problemSwearing = "Feature.ReportAbuse.Problem.Swearing",
            problemSwearingDesc = "Feature.ReportAbuse.ProblemDescription.Swearing",
            problemViolence = "Feature.ReportAbuse.Problem.Violence",
            problemViolenceDesc = "Feature.ReportAbuse.ProblemDescription.Violence",
            surfaceAvatar = "Feature.ReportAbuse.ProblemSurface.Avatar",
            surfaceDrawing = "Feature.ReportAbuse.ProblemSurface.DrawingOrCreation",
            surfaceExperience = "Feature.ReportAbuse.ProblemSurface.Experience",
            surfaceItem = "Feature.ReportAbuse.ProblemSurface.ItemOrAsset",
            surfaceMovement = "Feature.ReportAbuse.ProblemSurface.Movement",
            surfaceMusic = "Feature.ReportAbuse.ProblemSurface.MusicOrSoundEffect",
            surfaceTextChat = "Feature.ReportAbuse.ProblemSurface.TextChat",
            surfaceUsername = "Feature.ReportAbuse.ProblemSurface.Username",
            problemIPInfringement = "Feature.ReportAbuse.Problem.IpInfringement",
            problemIPInfringementDesc = "Feature.ReportAbuse.ProblemDescription.IpInfringement",
        })
    end

    if not FFlagPrefillPreciseSelectionChoices then
        return (React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 10,
                Size = UDim2.new(1, 0, 1, 0),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            },
            {
                SubmitReportDialog = React.createElement(
                    DefaultDualDropdownDialog,
                    {
                        analyticsContext = "Test",
                        localizationKeys = {
                            formTitle = "Feature.ReportAbuse.Title.SelectInSceneFinishYourReport",
                            formSubmit = "Feature.ReportAbuse.Label.Report",
                        },
                        onSubmitProps = {
                            hasNextSteps = true,
                            onProceedToNextStep = if not FFlagGenericAbuseReportingGranularExports then
                                a1.onSubmit
                            else
                                function(a1_2, a2, a3)
                                    -- Line: 371
                                    -- upvalues: a1 (val)
                                    -- types: a1_2: string, a2: string, a3: string
                                    a1.onSubmit(a1_2, a2, a3)
                                    return true
                                end,
                        },
                        onCloseProps = {hasPreviousSteps = false, onAbandon = a1.onBack},
                        footerContent = function()
                            -- Line: 381
                            -- upvalues: isShowUKOSAIllegalContentReportingLink (upval), React (upval), View (upval)
                            -- upvalues: OSAReportLink (upval)
                            if isShowUKOSAIllegalContentReportingLink() then
                                return React.createElement(
                                    View,
                                    {tag = "size-full-0 auto-y"},
                                    {OSALink = React.createElement(OSAReportLink)}
                                )
                            end

                            return nil
                        end,
                        reportProblems = if not FFlagDropUnroutableMultiReportOptions then
                            {
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Bullying",
                                    value = "bullying",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Bullying",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Cheating",
                                    value = "exploiting",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Cheating",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Dating",
                                    value = "dating",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Dating",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Hate",
                                    value = "hate",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Hate",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Links",
                                    value = "offsite links",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Links",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Personal",
                                    value = "personal question",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Personal",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Scamming",
                                    value = "scamming",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Scamming",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Swearing",
                                    value = "swearing",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Swearing",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Violence",
                                    value = "violence",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Violence",
                                },
                            }
                        else
                            {
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Bullying",
                                    value = "bullying",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Bullying",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Dating",
                                    value = "dating",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Dating",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Hate",
                                    value = "hate",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Hate",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Links",
                                    value = "offsite links",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Links",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Personal",
                                    value = "personal question",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Personal",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Swearing",
                                    value = "swearing",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Swearing",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.Problem.Violence",
                                    value = "violence",
                                    descriptionLocalizationKey = "Feature.ReportAbuse.ProblemDescription.Violence",
                                },
                            },
                        reportSurfaces = if not FFlagDropUnroutableMultiReportOptions then
                            {
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.Avatar",
                                    value = "avatar",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.DrawingOrCreation",
                                    value = "drawing",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.Experience",
                                    value = "experience",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.ItemOrAsset",
                                    value = "item",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.Movement",
                                    value = "movement",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.MusicOrSoundEffect",
                                    value = "music",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.TextChat",
                                    value = "text",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.Username",
                                    value = "username",
                                },
                            }
                        else
                            {
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.Avatar",
                                    value = "avatar",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.DrawingOrCreation",
                                    value = "drawing",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.Experience",
                                    value = "experience",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.ItemOrAsset",
                                    value = "item",
                                },
                                {
                                    localizationKey = "Feature.ReportAbuse.ProblemSurface.TextChat",
                                    value = "text",
                                },
                            },
                    }
                ),
            }
        ))
    end

    local u11 = getPreselectedSurfaceValue(a1.extractionResult)
    local surfaceAvatar = if u11 ~= "avatar" then
        if u11 ~= "item" then
            if u11 ~= "text" then nil else u6.surfaceTextChat
        else
            u6.surfaceItem
    else
        u6.surfaceAvatar
    local v1 = {surfaceAvatar}

    React.useEffect(
        function() -- Line: 81; upvalues: surfaceAvatar (val), a1 (val), Constants (upval)
            if surfaceAvatar then
                a1.analyticsDispatch({
                    type = Constants.AnalyticsActions.SetPrefilledSurfaceSelection,
                    prefilled_surface_selection = surfaceAvatar,
                })
            end
        end,
        v1
    )

    local useMemo = React.useMemo
    v1 = {
        u6.problemBullying,
        u6.problemBullyingDesc,
        u6.problemCheating,
        u6.problemCheatingDesc,
        u6.problemDating,
        u6.problemDatingDesc,
        u6.problemHate,
        u6.problemHateDesc,
        u6.problemLinks,
        u6.problemLinksDesc,
        u6.problemPersonal,
        u6.problemPersonalDesc,
        u6.problemScamming,
        u6.problemScammingDesc,
        u6.problemSwearing,
        u6.problemSwearingDesc,
        u6.problemViolence,
        u6.problemViolenceDesc,
        u6.problemIPInfringement,
        u6.problemIPInfringementDesc,
    }
    local v2 = useMemo(
        function() -- Line: 90; upvalues: FFlagDropUnroutableMultiReportOptions (upval), u6 (ref)
            if FFlagDropUnroutableMultiReportOptions then
                return {
                    {
                        value = "bullying",
                        label = u6.problemBullying,
                        description = u6.problemBullyingDesc,
                    },
                    {
                        value = "dating",
                        label = u6.problemDating,
                        description = u6.problemDatingDesc,
                    },
                    {
                        value = "hate",
                        label = u6.problemHate,
                        description = u6.problemHateDesc,
                    },
                    {
                        value = "offsite links",
                        label = u6.problemLinks,
                        description = u6.problemLinksDesc,
                    },
                    {
                        value = "personal question",
                        label = u6.problemPersonal,
                        description = u6.problemPersonalDesc,
                    },
                    {
                        value = "swearing",
                        label = u6.problemSwearing,
                        description = u6.problemSwearingDesc,
                    },
                    {
                        value = "violence",
                        label = u6.problemViolence,
                        description = u6.problemViolenceDesc,
                    },
                    {
                        value = "ip infringement",
                        label = u6.problemIPInfringement,
                        description = u6.problemIPInfringementDesc,
                    },
                }
            end

            return {
                {
                    value = "bullying",
                    label = u6.problemBullying,
                    description = u6.problemBullyingDesc,
                },
                {
                    value = "exploiting",
                    label = u6.problemCheating,
                    description = u6.problemCheatingDesc,
                },
                {
                    value = "dating",
                    label = u6.problemDating,
                    description = u6.problemDatingDesc,
                },
                {value = "hate", label = u6.problemHate, description = u6.problemHateDesc},
                {
                    value = "offsite links",
                    label = u6.problemLinks,
                    description = u6.problemLinksDesc,
                },
                {
                    value = "personal question",
                    label = u6.problemPersonal,
                    description = u6.problemPersonalDesc,
                },
                {
                    value = "scamming",
                    label = u6.problemScamming,
                    description = u6.problemScammingDesc,
                },
                {
                    value = "swearing",
                    label = u6.problemSwearing,
                    description = u6.problemSwearingDesc,
                },
                {
                    value = "violence",
                    label = u6.problemViolence,
                    description = u6.problemViolenceDesc,
                },
                {
                    value = "ip infringement",
                    label = u6.problemIPInfringement,
                    description = u6.problemIPInfringementDesc,
                },
            }
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v3 = {
        u6.surfaceAvatar,
        u6.surfaceDrawing,
        u6.surfaceExperience,
        u6.surfaceItem,
        u6.surfaceMovement,
        u6.surfaceMusic,
        u6.surfaceTextChat,
        u6.surfaceUsername,
    }
    local u63 = useMemo_2(
        function() -- Line: 195; upvalues: FFlagDropUnroutableMultiReportOptions (upval), u6 (ref)
            if FFlagDropUnroutableMultiReportOptions then
                return {
                    {value = "avatar", label = u6.surfaceAvatar},
                    {value = "drawing", label = u6.surfaceDrawing},
                    {value = "experience", label = u6.surfaceExperience},
                    {value = "item", label = u6.surfaceItem},
                    {value = "text", label = u6.surfaceTextChat},
                }
            end

            return {
                {value = "avatar", label = u6.surfaceAvatar},
                {value = "drawing", label = u6.surfaceDrawing},
                {value = "experience", label = u6.surfaceExperience},
                {value = "item", label = u6.surfaceItem},
                {value = "movement", label = u6.surfaceMovement},
                {value = "music", label = u6.surfaceMusic},
                {value = "text", label = u6.surfaceTextChat},
                {value = "username", label = u6.surfaceUsername},
            }
        end,
        v3
    )

    return (React.createElement(
        DefaultDualDropdownDialogV2,
        {
            title = u6.title,
            problems = v2,
            surfaces = u63,
            preselected = React.useMemo(
                function() -- Line: 227; upvalues: u11 (val), u63 (val)
                    local v1 = nil

                    if u11 ~= nil and u63 ~= nil then
                        local v2
                        local v3 = #u63

                        for i = 1, v3 do
                            v2 = u63[i]

                            if v2 and v2.value == u11 then
                                v1 = v2
                                break
                            end
                        end
                    end

                    return {surface = v1}
                end,
                {u11, u63}
            ),
            onClose = a1.onBack,
            onSubmit = a1.onSubmit,
        }
    ))
end