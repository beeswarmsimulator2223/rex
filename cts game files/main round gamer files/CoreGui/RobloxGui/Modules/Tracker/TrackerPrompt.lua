-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Tracker.TrackerPrompt
-- Decompile time: 3.90 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")

game:GetService("ContentProvider")

local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local Toast = UIBlox.App.Dialog.Toast
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local renderWithCoreScriptsStyleProvider = require(RobloxGui.Modules.Common.renderWithCoreScriptsStyleProvider)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local TrackerPromptType = require(RobloxGui.Modules.Tracker.TrackerPromptType)
local v1 = game:DefineFastFlag("TrackerPromptNewCopyForCameraPerformanceEnabled", false)
local u73 = game:DefineFastString("CameraUnavailableUrl", "https://help.roblox.com/hc/articles/17877687557396")
local v2 = Roact.PureComponent:extend("TrackerPrompt")
v2.validateProps = t.strictInterface({promptType = t.optional(t.string)})
local u85 = {[TrackerPromptType.None] = ""}
u85[TrackerPromptType.VideoNoPermission] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.UnableToAccessCamera"))
u85[TrackerPromptType.NotAvailable] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.NotAvailable"))
u85[TrackerPromptType.FeatureDisabled] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.FacialAnimation"))
local LODCameraRecommendDisable = TrackerPromptType.LODCameraRecommendDisable
local v3 = if not v1 then
    RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.VideoPerformancePromptDisable")
else
    RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.LowPerformanceDetected")
u85[LODCameraRecommendDisable] = v3
u85[TrackerPromptType.NoDynamicHeadEquipped] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.PromptNoDynamicHeadEquipped"))
u85[TrackerPromptType.VideoUnsupported] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.VideoUnsupported"))
u85[TrackerPromptType.UnsupportedDevice] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Heading.NotAvailable"))
u85[TrackerPromptType.CameraUnavailable] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.CameraUnavailable"))
local u137 = {[TrackerPromptType.None] = ""}
u137[TrackerPromptType.VideoNoPermission] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.UnableToAccessCamera"))
u137[TrackerPromptType.NotAvailable] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.NotAvailable"))
u137[TrackerPromptType.FeatureDisabled] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.FeatureDisabled"))
u137[TrackerPromptType.LODCameraRecommendDisable] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.VideoPerformancePromptDisable"))
u137[TrackerPromptType.NoDynamicHeadEquipped] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.PromptNoDynamicHeadEquipped"))
u137[TrackerPromptType.VideoUnsupported] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.VideoUnsupported"))
u137[TrackerPromptType.UnsupportedDevice] = (RobloxTranslator:FormatByKey("Feature.FaceChat.Subtitle.UnsupportedDevice"))
u137[TrackerPromptType.CameraUnavailable] = (RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.Subtitle.CameraUnavailable"))

local function openWebview(a1) -- Line: 77; upvalues: HttpService (val), RobloxTranslator (val), GuiService (val)
    GuiService:BroadcastNotification(
        HttpService:JSONEncode({
            presentationStyle = 2,
            visible = true,
            title = if not game:GetEngineFeature("SetWebViewTitle") then
                nil
            else
                RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.CameraUnavailable"),
            url = a1,
        }),
        20
    )
end

function v2.init(a1) -- Line: 90
    a1.promptType = a1.props.promptType
end

function v2.render(a1)
    -- Line: 94
    -- upvalues: Roact (val), TrackerPromptType (val), Toast (val), Images (val), u85 (val), u137 (val)
    -- upvalues: openWebview (val), u73 (val), renderWithCoreScriptsStyleProvider (val)
    a1.promptType = a1.props.promptType
    local createElement = Roact.createElement
    local v1 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v2 = {}
    local v3 = false

    if a1.promptType ~= TrackerPromptType.None then
        v3 = Roact.createElement(
            Toast,
            {
                duration = 8,
                toastContent = {
                    iconImage = Images["icons/status/alert"],
                    toastTitle = u85[a1.promptType],
                    toastSubtitle = u137[a1.promptType],
                    onDismissed = function() -- Line: 106
                    end,
                    onActivated = function()
                        -- Line: 107
                        -- upvalues: a1 (val), TrackerPromptType (upval), openWebview (upval), u73 (upval)
                        if a1.promptType == TrackerPromptType.CameraUnavailable then
                            openWebview(u73)
                        end
                    end,
                },
            }
        )
    end

    v2.Toast = v3

    return Roact.createElement(
        "ScreenGui",
        {
            AutoLocalize = false,
            DisplayOrder = 10,
            IgnoreGuiInset = true,
            OnTopOfCoreBlur = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            Content = renderWithCoreScriptsStyleProvider({TrackerPrompt = createElement("Frame", v1, v2)}),
        }
    )
end

return v2