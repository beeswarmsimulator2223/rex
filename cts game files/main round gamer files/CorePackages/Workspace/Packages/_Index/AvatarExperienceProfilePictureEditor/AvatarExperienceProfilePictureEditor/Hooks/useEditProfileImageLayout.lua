-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageLayout
-- Decompile time: 2.71 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local Constants = require(AvatarExperienceProfilePictureEditor.Constants)
local computeCutoutFieldOfViewDeg = require(AvatarExperienceProfilePictureEditor.Shared.computeCutoutFieldOfViewDeg)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useScreenSize = RobloxAppHooks.useScreenSize
local FFlagSplitPaneProfileEditFillPane = (require(Parent.SharedFlags)).FFlagSplitPaneProfileEditFillPane

local function computeVisiblePeekabooPreviewHeight(a1, a2)
    -- Line: 54
    -- upvalues: Constants (val)
    -- types: a1: number, a2: number
    return a1 + a2 + Constants.StackedPreviewBottomMargin
end

local function computeEditProfileImageLayout(a1)
    -- Line: 59
    -- upvalues: Constants (val), computeCutoutFieldOfViewDeg (val)
    local v1 = if a1.deviceOrientation ~= "Landscape" then "stacked" else "split"
    local v2 = a1.screenSize.X - a1.guiInset.left - a1.guiInset.right
    local v3 = a1.screenSize.Y - a1.guiInset.top - a1.guiInset.bottom
    local v4 = v2
        - (if v1 ~= "split" then
            0
        else
            math.floor(v2 * Constants.SplitControlsPaneWidthScale + 0.5))
    local v5 = math.floor((math.min(v4 * 0.6666666666666666, v3 * 0.375)) + 0.5)
    local v6 = a1.guiInset.top + (if v1 ~= "split" then 36 else 72)
    local v7 = a1.guiInset.top + 12

    return {
        mode = v1,
        safeWidth = v2,
        previewWidth = v4,
        previewHeight = v3,
        visiblePreviewHeight = if v1 ~= "split" then v6 + v5 + Constants.StackedPreviewBottomMargin else v3,
        cutoutSize = v5,
        cutoutTopOffset = v6,
        closeButtonTopOffset = v7,
        cutoutFieldOfViewDeg = computeCutoutFieldOfViewDeg({viewportHeightPix = v3, cutoutTopOffsetPix = v6, cutoutDiameterPix = v5}),
    }
end

return {
    useEditProfileImageLayout = function(a1)
        -- Line: 93
        -- upvalues: useDeviceOrientation (val), useScreenSize (val), FFlagSplitPaneProfileEditFillPane (val)
        -- upvalues: computeEditProfileImageLayout (val)
        -- types: a1: table
        local v1 = useDeviceOrientation()
        local v2 = useScreenSize()

        if not FFlagSplitPaneProfileEditFillPane then
            return (computeEditProfileImageLayout({guiInset = a1.guiInset, deviceOrientation = v1, screenSize = v2}))
        end

        local containerSize = a1.containerSize

        return (computeEditProfileImageLayout({
            guiInset = a1.guiInset,
            deviceOrientation = if not containerSize then
                v1
            else
                if not (containerSize.Y < containerSize.X) then nil else "Landscape",
            screenSize = containerSize or v2,
        }))
    end,
    computeEditProfileImageLayout = computeEditProfileImageLayout,
}