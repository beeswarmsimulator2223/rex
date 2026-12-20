-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiIntegrationTypes
-- Decompile time: 0.46 ms

return {
    NavButtonType = {back = "back", close = "close", none = "none"},
    SduiRequestConcurrencyPolicy = {Dedupe = "dedupe", LatestWins = "latestWins"},
    SduiRequestStatus = {
        FailedToLoad = "FailedToLoad",
        LoadedFromCache = "LoadedFromCache",
        LoadedFromNetwork = "LoadedFromNetwork",
    },
    SduiResponseType = {Protobuf = "protobuf", ProtobufJson = "protobuf-json"},
    UiStatus = {Loading = "Loading", Error = "Error", Resolved = "Resolved"},
}