-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.Carousel
-- Decompile time: 8.00 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local CapturesRetrieved = require(Parent_2.Actions.CapturesRetrieved)
local CaptureType = require(Parent_2.Enums.CaptureType)
local CarouselClosed = require(Parent_2.Actions.CarouselClosed)
local CarouselIndexSelected = require(Parent_2.Actions.CarouselIndexSelected)
local CarouselOpened = require(Parent_2.Actions.CarouselOpened)
local DeleteWarningModalClosed = require(Parent_2.Actions.DeleteWarningModalClosed)
local DeleteWarningModalOpened = require(Parent_2.Actions.DeleteWarningModalOpened)

require(Parent_2.Types)

local FFlagUseRbxstorageInGallery = require(Parent_2.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

local function findNewSelectedCaptureIndex(a1, a2, a3)
    -- Line: 32
    -- upvalues: FFlagUseRbxstorageInGallery (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val), Cryo (val)
    -- upvalues: CaptureType (val)
    -- types: a1: table, a2: number
    if not FFlagUseRbxstorageInGallery
        and a1[a2] ~= nil
        and a1[a2].filePath == a3.filePath
        and not FFlagEnableCapturesGalleryRetrievalCoreScript then
        return a2
    end

    return Cryo.List.findWhere(
        a1,
        function(a1)
            -- Line: 47
            -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), a3 (val)
            -- upvalues: FFlagUseRbxstorageInGallery (upval), CaptureType (upval)
            if FFlagEnableCapturesGalleryRetrievalCoreScript then
                return (tostring(a1.CaptureTime.UnixTimestampMillis))
                    == tostring(a3.CaptureTime.UnixTimestampMillis)
            end

            if FFlagUseRbxstorageInGallery
                and a1.type == CaptureType.Video
                and a3.type == CaptureType.Video then
                return a1.thumbnailKey == a3.thumbnailKey
            end

            if FFlagUseRbxstorageInGallery
                and a1.type == CaptureType.Screenshot
                and a3.type == CaptureType.Screenshot then
                return a1.filePath == a3.filePath
            end

            if not FFlagUseRbxstorageInGallery then
                return a1.filePath == a3.filePath
            end

            return false
        end
    )
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[CapturesRetrieved.name] = function(a1, a2)
    -- Line: 72
    -- upvalues: Cryo (val), findNewSelectedCaptureIndex (val)
    -- types: a1: table
    if a1.IsOpen == false then
        return a1
    end

    if #a2.captures == 0 then
        return Cryo.Dictionary.join(
            a1,
            {IsOpen = false, SelectedCaptureIndex = 0}
        )
    end

    if a2.selectedCapture == nil then
        return Cryo.Dictionary.join(
            a1,
            {
                SelectedCaptureIndex = math.min(a1.SelectedCaptureIndex, #a2.captures),
            }
        )
    end

    assert(a2.selectedCapture ~= nil, "CapturesRetrieved selectedCapture should not be nil")

    local v1 = findNewSelectedCaptureIndex(a2.captures, a1.SelectedCaptureIndex, a2.selectedCapture)

    if v1 == a1.SelectedCaptureIndex then
        return a1
    end

    if v1 ~= nil then
        return Cryo.Dictionary.join(
            a1,
            {SelectedCaptureIndex = v1}
        )
    end

    return Cryo.Dictionary.join(
        a1,
        {
            SelectedCaptureIndex = math.clamp(a1.SelectedCaptureIndex - 1, 1, #a2.captures),
        }
    )
end

v1[CarouselClosed.name] = function(a1, a2) -- Line: 117; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {IsOpen = false, SelectedCaptureIndex = 0}
    )
end

v1[CarouselIndexSelected.name] = function(a1, a2) -- Line: 124; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {SelectedCaptureIndex = a2.index}
    )
end

v1[CarouselOpened.name] = function(a1, a2) -- Line: 130; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {IsOpen = true, SelectedCaptureIndex = a2.index}
    )
end

v1[DeleteWarningModalClosed.name] = function(a1, a2) -- Line: 137; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {IsDeleteWarningModalOpen = false}
    )
end

v1[DeleteWarningModalOpened.name] = function(a1, a2) -- Line: 143; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {IsDeleteWarningModalOpen = true}
    )
end

return createReducer(
    {IsOpen = false, IsDeleteWarningModalOpen = false, SelectedCaptureIndex = 0},
    v1
)