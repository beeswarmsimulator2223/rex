-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Nodes.createScreenshotNode
-- Decompile time: 9.63 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local View = Foundation.View

require(MomentsCommon.Media.MediaTypes)
require(MomentsCommon.Media.mediaNodeRegistry)

local preloadFastInts = require(MomentsCommon.Media.Preload.preloadFastInts)
local FFlagMomentsPreloadScreenshotImageLabel = require(MomentsCommon.Flags.FFlagMomentsPreloadScreenshotImageLabel)

local function renderCorner(a1) -- Line: 73; upvalues: React (val)
    if a1 ~= nil then
        return (React.createElement(
            "UICorner",
            {CornerRadius = a1}
        ))
    end

    return nil
end

return {
    kind = "screenshot",
    create = function(a1, a2)
        -- Line: 81
        -- upvalues: preloadFastInts (val), Signals (val), FFlagMomentsPreloadScreenshotImageLabel (val), React (val)
        -- upvalues: View (val)
        local image = a1.image
        local v1 = true

        if image == nil then
            v1 = a1.imageContent ~= nil
        end

        assert(v1, "createScreenshotNode: screenshot content is required")

        local poster = a1.poster
        local durationSeconds = a1.durationSeconds

        if not durationSeconds then
            durationSeconds = preloadFastInts.getScreenshotDurationSeconds()
        end

        local imageContent = a1.imageContent

        if not imageContent then
            imageContent = Content.fromUri(image)
        end

        local posterContent = a1.posterContent

        if not posterContent then
            posterContent = if poster == nil then nil else Content.fromUri(poster)
        end

        local u35, u36 = Signals.createSignal(0)
        local v2, u41 = Signals.createSignal(false)
        local v3, u46 = Signals.createSignal(nil)
        local u47 = false
        local u48 = false
        local u61 = a2.runService.Heartbeat:Connect(function(a1)
            -- Line: 98
            -- upvalues: u48 (ref), u47 (ref), u35 (val), durationSeconds (val), u36 (val)
            -- types: a1: number
            if not u48 and u47 then
                local v1 = u35(false) + a1

                if durationSeconds <= v1 then
                    v1 = v1 % durationSeconds
                end

                u36(v1)
            end
        end)
        local u65 = nil

        if image == nil then
            u41(true)
        else
            u65 = (a2.contentProvider:GetAssetFetchStatusChangedSignal(image)):Connect(function()
                -- Line: 113
                -- upvalues: a2 (val), image (val), u41 (val), u46 (val)
                local AssetFetchStatus = a2.contentProvider:GetAssetFetchStatus(image)
                u41(AssetFetchStatus == Enum.AssetFetchStatus.Success)
                u46(if AssetFetchStatus ~= Enum.AssetFetchStatus.Failure then nil else ("screenshot load failed: %*"):format(AssetFetchStatus.Name))
            end)
            local AssetFetchStatus = a2.contentProvider:GetAssetFetchStatus(image)

            u41(AssetFetchStatus == Enum.AssetFetchStatus.Success)
            u46(if AssetFetchStatus ~= Enum.AssetFetchStatus.Failure then nil else ("screenshot load failed: %*"):format(AssetFetchStatus.Name))
        end

        return {
            kind = "screenshot",
            usesDecoder = false,
            zIndex = 0,
            id = a1.id,
            assets = function() -- Line: 129; upvalues: posterContent (val), imageContent (val)
                if posterContent ~= nil then
                    return {imageContent, posterContent}
                end

                return {imageContent}
            end,
            download = function()
                -- Line: 136
                -- upvalues: u48 (ref), FFlagMomentsPreloadScreenshotImageLabel (upval), imageContent (val)
                -- upvalues: posterContent (val), a2 (val)
                local v1

                if u48 then
                    return
                end

                if not FFlagMomentsPreloadScreenshotImageLabel then
                    v1 = {}

                    for i, j in if posterContent == nil then {imageContent} else {imageContent, posterContent} do
                        if j.Uri ~= nil then
                            table.insert(v1, j.Uri)
                        end
                    end

                    if #v1 > 0 then
                        a2.contentProvider:PreloadAsync(v1)
                    end

                    return
                end

                v1 = {}
                local v2 = nil

                if imageContent.Uri ~= nil then
                    local ImageLabel = Instance.new("ImageLabel")
                    ImageLabel.Image = imageContent.Uri
                    v2 = ImageLabel

                    table.insert(v1, ImageLabel)
                end

                if posterContent ~= nil and posterContent.Uri ~= nil then
                    table.insert(v1, posterContent.Uri)
                end

                if #v1 > 0 then
                    a2.contentProvider:PreloadAsync(v1)
                end

                if v2 ~= nil then
                    v2:Destroy()
                end
            end,
            render = function(a1) -- Line: 195; upvalues: React (upval), View (upval), posterContent (val), imageContent (val)
                local v1, v2, v3
                local createElement = React.createElement
                local v4 = View
                local v5 = {}

                if posterContent == nil then
                    v1 = nil
                else
                    local createElement_2 = React.createElement
                    v2 = {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1)}
                    local scaleType = a1.scaleType or Enum.ScaleType.Crop
                    v2.ScaleType = scaleType
                    v2.ImageContent = posterContent
                    v3 = {}
                    local cornerRadius = a1.cornerRadius
                    v3.Corner = if cornerRadius == nil then
                        nil
                    else
                        React.createElement(
                            "UICorner",
                            {CornerRadius = cornerRadius}
                        )
                    v1 = createElement_2("ImageLabel", v2, v3)
                end

                v5.Poster = v1
                local createElement_4 = React.createElement
                v2 = {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)}
                local scaleType_2 = a1.scaleType or Enum.ScaleType.Crop
                v2.ScaleType = scaleType_2
                v2.ImageContent = imageContent
                v2.ref = a1.setSurface
                v3 = {}
                local cornerRadius_2 = a1.cornerRadius
                v3.Corner = if cornerRadius_2 == nil then
                    nil
                else
                    React.createElement(
                        "UICorner",
                        {CornerRadius = cornerRadius_2}
                    )
                v5.Base = createElement_4("ImageLabel", v2, v3)

                return createElement(
                    v4,
                    {tag = "size-full", ZIndex = 0},
                    v5
                )
            end,
            play = function() -- Line: 178; upvalues: u47 (ref)
                u47 = true
            end,
            pause = function() -- Line: 182; upvalues: u47 (ref)
                u47 = false
            end,
            seek = function(a1) -- Line: 187; upvalues: u36 (val), durationSeconds (val); types: a1: number
                u36((math.clamp(a1, 0, durationSeconds)))
            end,
            dispose = function() -- Line: 226; upvalues: u48 (ref), u47 (ref), u61 (val), u65 (ref)
                if u48 then
                    return
                end

                u48 = true
                u47 = false

                u61:Disconnect()

                if u65 ~= nil then
                    u65:Disconnect()
                end
            end,
            getPosition = u35,
            getDuration = function() -- Line: 191; upvalues: durationSeconds (val)
                return durationSeconds
            end,
            getIsImageLoaded = v2,
            getFailureReason = v3,
        }
    end,
}