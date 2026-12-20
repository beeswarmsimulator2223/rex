-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.RetrieveCaptures
-- Decompile time: 5.16 ms

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local CapturesRetrieved = require(Parent.Actions.CapturesRetrieved)
local Constants = require(Parent.Constants)

require(Parent.Types)

local fetchCapturesFromGallery = require(Parent.Utils.fetchCapturesFromGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCaptureServiceRetrieveCapturesSafeguard = require(Parent.Flags.FFlagCaptureServiceRetrieveCapturesSafeguard)
local FFlagCapturesFetchUseSharedUtility = require(Parent.Flags.FFlagCapturesFetchUseSharedUtility)

local function getSelectedCapture(a1) -- Line: 16; upvalues: Constants (val)
    local SelectedCaptureIndex = a1[Constants.RoduxKey].Carousel.SelectedCaptureIndex

    if SelectedCaptureIndex ~= nil then
        return a1[Constants.RoduxKey].Captures[SelectedCaptureIndex]
    end

    return nil
end

return function()
    -- Line: 25
    -- upvalues: Constants (val), FFlagCapturesFetchUseSharedUtility (val), fetchCapturesFromGallery (val)
    -- upvalues: CapturesRetrieved (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureService (val)
    -- upvalues: FFlagCaptureServiceRetrieveCapturesSafeguard (val)
    return function(a1)
        -- Line: 26
        -- upvalues: Constants (upval), FFlagCapturesFetchUseSharedUtility (upval), fetchCapturesFromGallery (upval)
        -- upvalues: CapturesRetrieved (upval), FFlagEnableCapturesGalleryRetrievalCoreScript (upval)
        -- upvalues: CaptureService (upval), FFlagCaptureServiceRetrieveCapturesSafeguard (upval)
        local v1 = a1:getState()
        local SelectedCaptureIndex = v1[Constants.RoduxKey].Carousel.SelectedCaptureIndex
        local v2 = if SelectedCaptureIndex == nil then
            nil
        else
            v1[Constants.RoduxKey].Captures[SelectedCaptureIndex]

        if FFlagCapturesFetchUseSharedUtility then
            v1 = fetchCapturesFromGallery()
            a1:dispatch((CapturesRetrieved(v1, v2)))

            return
        end

        if FFlagEnableCapturesGalleryRetrievalCoreScript then
            local success, err = pcall(function() -- Line: 34; upvalues: CaptureService (upval)
                local v1, v2 = CaptureService:ReadCapturesFromGalleryAsync()

                if v1 == Enum.ReadCapturesFromGalleryResult.Success then
                    return v2
                end

                return nil
            end)
            local v3 = {}

            if not success then
                warn("Failed to retrieve captures from gallery")
                return
            end

            for i, v in ipairs((err:GetCurrentPage())) do
                table.insert(v3, v)
            end

            a1:dispatch((CapturesRetrieved(v3, v2)))

            return
        end

        if not FFlagCaptureServiceRetrieveCapturesSafeguard then
            v1 = CaptureService:RetrieveCaptures()
            a1:dispatch((CapturesRetrieved(v1, v2)))

            return
        end

        local success_2, err_2 = pcall(function() -- Line: 54; upvalues: CaptureService (upval)
            return CaptureService:RetrieveCaptures()
        end)

        if success_2 then
            a1:dispatch((CapturesRetrieved(err_2, v2)))
            return
        end

        warn("Failed to retrieve captures from gallery")
    end
end