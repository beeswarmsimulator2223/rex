-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.creationFlowStrings
-- Decompile time: 0.99 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local v1 = {
    CommunityStandardsText = "Feature.Moments.Description.CommunityStandards",
    CreationTooltip = "Feature.Moments.Disclaimer.EveryoneMoments",
    EditingCtaMusic = "Feature.Moments.Label.Music",
    GeneralAllChipLabel = "Feature.Moments.Label.All",
    GeneralCtaBack = "Feature.Moments.Action.Back",
    GeneralCtaCancel = "Feature.Moments.Action.Cancel",
    GeneralCtaDone = "Feature.Moments.Action.Done",
    GeneralCtaLeave = "Feature.Moments.Action.Leave",
    GeneralCtaOk = "Feature.Moments.Action.Ok",
    GeneralCtaRetry = "Feature.Moments.Action.Retry",
    GeneralCtaReturn = "Feature.Moments.Action.Back",
    GeneralCtaSave = "Feature.Moments.Action.Save",
    GeneralCtaShowMore = "Feature.Moments.Action.ShowMore",
    GeneralEmptyStateText = "Feature.Moments.Description.EmptyCapturesLibrary",
    GeneralPhotosChipLabel = "Feature.Moments.Label.Photos",
    GeneralSearchPlaceholder = "Feature.Moments.Label.Search",
    GeneralVideosChipLabel = "Feature.Moments.Label.Videos",
    GenerateTextCta = "Feature.Moments.Action.GenerateText",
    GenerateTextOptionsTitle = "Feature.Moments.Title.GenerateTextOptions",
    ToneCinematic = "Feature.Moments.Label.Tone.Cinematic",
    ToneFunny = "Feature.Moments.Label.Tone.Funny",
    ToneHeading = "Feature.Moments.Label.Tone",
    ToneHype = "Feature.Moments.Label.Tone.Hype",
    ToneNeutral = "Feature.Moments.Label.Tone.Neutral",
    LeaveMomentCreationBody = "Feature.Moments.Description.LeaveMomentsCreation",
    LeaveMomentCreationTitle = "Feature.Moments.Title.LeaveMomentCreation",
    MusicNoResults = "Feature.Moments.Description.NoMusicResults",
    MusicSearchError = "Feature.Moments.Label.Error",
    MusicSavedEmptySubtitle = "Feature.Catalog.Message.Favorites.Empty",
    MusicSavedEmptyTitle = "Feature.Moments.Description.NothingHereYet",
    MusicTabTrending = "Feature.Moments.Label.FeedTrending",
    PublishingAllowComments = "Feature.Moments.Label.AllowComments",
    PublishingCtaContinue = "Feature.Moments.Action.Continue",
    PublishingCtaPrimary = "Feature.Moments.Action.Post",
    PublishingCtaReturn = "Feature.Moments.Action.Back",
    PublishingCtaSecondary = "Feature.Moments.Action.Back",
    PublishingDescription = "Feature.Moments.Description.PublishMoment",
    StayFriendlyModeration = "Feature.Moments.Label.StayFriendlyModeration",
}

if (require(MomentsCreation.Flags.FFlagMomentsTextOverlayDragToDeleteRefinement)) then
    v1.TextOverlayDragHereToDelete = "Feature.Moments.Label.DragHereToDelete"
end

if FFlagMomentsReframeTool then
    v1.ReframeBadgeLabel = "Feature.Moments.Reframe.Badge.Label"
    v1.ReframeTitle = "Feature.Moments.Reframe.Editor.Title"
    v1.ReframeCropHeading = "Feature.Moments.Reframe.Editor.Section.Frame"
    v1.ReframeCameraHeading = "Feature.Moments.Reframe.Editor.Section.Camera"
    v1.ReframeAdjustHeading = "Feature.Moments.Reframe.Editor.Section.Adjust"
    v1.ReframeReset = "Feature.Moments.Reframe.Editor.Reset"
    v1.ReframeDiscardTitle = "Feature.Moments.Reframe.Editor.DiscardTitle"
    v1.ReframeDiscardBody = "Feature.Moments.Reframe.Editor.DiscardBody"
    v1.ReframeDistance = "Feature.Moments.Reframe.Editor.Section.Distance"
    v1.ReframeDistanceClose = "Feature.Moments.Reframe.Distance.Close"
    v1.ReframeDistanceFar = "Feature.Moments.Reframe.Distance.Far"
    v1.ReframeReverseDirection = "Feature.Moments.Reframe.Editor.ReverseDirection"
    v1.ReframeModeOriginal = "Feature.Moments.Reframe.Preset.YourCamera"
    v1.ReframeModeFollow = "Feature.Moments.Reframe.Preset.Follow"
    v1.ReframeModeFront = "Feature.Moments.Reframe.Preset.Front"
    v1.ReframeModeAbove = "Feature.Moments.Reframe.Preset.Above"
    v1.ReframeModeOrbit = "Feature.Moments.Reframe.Preset.Orbit"
    v1.ReframeModeDrone = "Feature.Moments.Reframe.Preset.Drone"
    v1.ReframeModeAction = "Feature.Moments.Reframe.Preset.Action"
end

return v1