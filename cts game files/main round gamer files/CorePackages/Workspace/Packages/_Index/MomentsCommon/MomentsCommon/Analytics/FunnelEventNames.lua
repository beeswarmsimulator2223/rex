-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.FunnelEventNames
-- Decompile time: 7.83 ms

local v1 = {
    AppNavigation = "App Navigation",
    CreationFlow = "Creation Flow",
    MusicEnhancement = "Music Enhancement",
    TextOverlayEnhancement = "Text Enhancement",
    StickerOverlayEnhancement = "Sticker Enhancement",
    TrimEnhancement = "Trim Enhancement",
    VoiceEnhancement = "Voice Enhancement",
    DraftRecovery = "Draft Recovery",
}
local v2 = {
    AppLaunched = "AppLaunched",
    TrendingScreenView = "TrendingScreenView",
    MyMomentsScreenView = "MyMomentsScreenView",
    UserProfileScreenView = "UserProfileScreenView",
}
local v3 = {
    CreateIntent = "CreateIntent",
    GalleryItemSelected = "GalleryItemSelected",
    GalleryItemSelectedContinuePressed = "GalleryItemSelectedContinuePressed",
    EditingScreenContinuePressed = "EditingScreenContinuePressed",
    Published = "Published",
}
local v4 = {
    MusicButtonPressed = "MusicButtonPressed",
    MusicSelected = "MusicSelected",
    MusicApplied = "MusicApplied",
}
local v5 = {TextOverlayButtonPressed = "TextOverlayButtonPressed", TextOverlayCompleted = "TextOverlayCompleted"}
local v6 = {
    StickerOverlayButtonPressed = "StickerOverlayButtonPressed",
    StickerOverlaySelected = "StickerOverlaySelected",
    StickerOverlayCompleted = "StickerOverlayCompleted",
}
local v7 = {TrimButtonPressed = "TrimButtonPressed", TrimCompleted = "TrimCompleted"}
local v8 = {
    VoiceButtonPressed = "VoiceButtonPressed",
    VoiceTextEntered = "VoiceTextEntered",
    VoiceGeneratePressed = "VoiceGeneratePressed",
    VoiceGenerateSucceeded = "VoiceGenerateSucceeded",
    VoiceApplied = "VoiceApplied",
}
local v9 = {DraftRestored = "DraftRestored", DraftPublished = "DraftPublished"}
local v10 = {}
v10[v1.AppNavigation] = {
    [v2.AppLaunched] = {stepNumber = 1, stepName = "App Launched"},
    [v2.TrendingScreenView] = {stepNumber = 2, stepName = "Trending Screen View"},
    [v2.MyMomentsScreenView] = {stepNumber = 3, stepName = "My Moments Screen View"},
    [v2.UserProfileScreenView] = {stepNumber = 4, stepName = "User Profile Screen View"},
}
v10[v1.CreationFlow] = {
    [v3.CreateIntent] = {stepNumber = 1, stepName = "Create Intent"},
    [v3.GalleryItemSelected] = {stepNumber = 2, stepName = "Gallery Item Selected"},
    [v3.GalleryItemSelectedContinuePressed] = {stepNumber = 3, stepName = "Gallery Item Selected Continue Pressed"},
    [v3.EditingScreenContinuePressed] = {stepNumber = 4, stepName = "Editing Screen Continue Pressed"},
    [v3.Published] = {stepNumber = 5, stepName = "Published"},
}
v10[v1.MusicEnhancement] = {
    [v4.MusicButtonPressed] = {stepNumber = 1, stepName = "Music Button Pressed"},
    [v4.MusicSelected] = {stepNumber = 2, stepName = "Music Selected"},
    [v4.MusicApplied] = {stepNumber = 3, stepName = "Music Applied"},
}
v10[v1.TrimEnhancement] = {
    [v7.TrimButtonPressed] = {stepNumber = 1, stepName = "Trim Button Pressed"},
    [v7.TrimCompleted] = {stepNumber = 2, stepName = "Trim Completed"},
}
v10[v1.TextOverlayEnhancement] = {
    [v5.TextOverlayButtonPressed] = {stepNumber = 1, stepName = "Text Overlay Button Pressed"},
    [v5.TextOverlayCompleted] = {stepNumber = 2, stepName = "Text Overlay Completed"},
}
v10[v1.StickerOverlayEnhancement] = {
    [v6.StickerOverlayButtonPressed] = {stepNumber = 1, stepName = "Sticker Overlay Button Pressed"},
    [v6.StickerOverlaySelected] = {stepNumber = 2, stepName = "Sticker Overlay Selected"},
    [v6.StickerOverlayCompleted] = {stepNumber = 3, stepName = "Sticker Overlay Completed"},
}
v10[v1.VoiceEnhancement] = {
    [v8.VoiceButtonPressed] = {stepNumber = 1, stepName = "Voice Button Pressed"},
    [v8.VoiceTextEntered] = {stepNumber = 2, stepName = "Voice Text Entered"},
    [v8.VoiceGeneratePressed] = {stepNumber = 3, stepName = "Voice Generate Pressed"},
    [v8.VoiceGenerateSucceeded] = {stepNumber = 4, stepName = "Voice Generate Succeeded"},
    [v8.VoiceApplied] = {stepNumber = 5, stepName = "Voice Applied"},
}
v10[v1.DraftRecovery] = {
    [v9.DraftRestored] = {stepNumber = 1, stepName = "Draft Restored"},
    [v9.DraftPublished] = {stepNumber = 2, stepName = "Draft Published"},
}

return {
    FunnelTypes = v1,
    FunnelSteps = v10,
    CreationIntentSource = {Captures = "Captures", CapturesCarousel = "CapturesCarousel", TopBar = "TopBar"},
    AppNavigationSteps = v2,
    CreationFlowSteps = v3,
    MusicEnhancementSteps = v4,
    TrimEnhancementSteps = v7,
    TextOverlayEnhancementSteps = v5,
    StickerOverlayEnhancementSteps = v6,
    VoiceEnhancementSteps = v8,
    DraftRecoverySteps = v9,
}