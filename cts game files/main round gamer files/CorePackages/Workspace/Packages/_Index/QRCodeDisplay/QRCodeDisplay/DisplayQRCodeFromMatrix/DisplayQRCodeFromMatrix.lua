-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.QRCodeDisplay.QRCodeDisplay.DisplayQRCodeFromMatrix.DisplayQRCodeFromMatrix
-- Decompile time: 3.93 ms

local AssetService = game:GetService("AssetService")
local Parent = script:FindFirstAncestor("QRCodeDisplay").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local drawImage = require(script.Parent.drawImage)
local u22 = {backgroundTransparency = 0, pixelTransparency = 0, sideLength = 200}
u22.backgroundColor3 = Color3.fromRGB(255, 255, 255)
u22.pixelColor3 = Color3.fromRGB(0, 0, 0)

local function getQrCodeImageSize(a1, a2) -- Line: 36; types: a1: number, a2: number?
    if not a2 then
        return a1
    end

    assert(type(a2) == "number", "rotation must be a number")

    if a2 % 90 == 0 then
        return a1
    end

    local v1 = math.rad(a2)

    return (math.round(a1 / ((math.sin(v1)) + (math.cos(v1)))))
end

return function(a1)
    -- Line: 51
    -- upvalues: Dash (val), u22 (val), React (val), AssetService (val), drawImage (val)
    -- types: a1: table
    local u44, v1
    local u5 = Dash.join(u22, a1)
    local v2, u10 = React.useState(nil)
    local u13 = React.createRef()
    local sideLength = u5.sideLength
    local qrCodeRotation = u5.qrCodeRotation

    if qrCodeRotation then
        assert(type(qrCodeRotation) == "number", "rotation must be a number")

        if qrCodeRotation % 90 ~= 0 then
            v1 = math.rad(qrCodeRotation)
            u44 = math.round(sideLength / ((math.sin(v1)) + (math.cos(v1))))
        else
            u44 = sideLength
        end
    else
        u44 = sideLength
    end

    local useEffect = React.useEffect
    v1 = {u44, u5.qrCodeMatrix, u5.pixelColor3, u5.pixelTransparency}

    useEffect(
        function()
            -- Line: 58
            -- upvalues: u13 (val), u44 (val), AssetService (upval), u10 (val), drawImage (upval), u5 (val)
            if not u13.current or u13.current.Size.X ~= u44 then
                u13.current = AssetService:CreateEditableImage({Size = Vector2.new(u44, u44)})
                u10(Content.fromObject(u13.current))
            end

            drawImage(u13.current, u44, u5.qrCodeMatrix, u5.pixelColor3, u5.pixelTransparency)
        end,
        v1
    )

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundColor3 = u5.backgroundColor3,
            BackgroundTransparency = u5.backgroundTransparency,
            Size = UDim2.fromOffset(u5.sideLength, u5.sideLength),
        },
        {
            ImageLabel = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    ImageContent = v2,
                    Position = UDim2.fromScale(0.5, 0.5),
                    Rotation = u5.qrCodeRotation,
                    Size = UDim2.fromOffset(u44, u44),
                }
            ),
        }
    )
end