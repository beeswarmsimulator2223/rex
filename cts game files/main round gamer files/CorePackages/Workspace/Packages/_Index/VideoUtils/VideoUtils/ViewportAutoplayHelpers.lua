-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.ViewportAutoplayHelpers
-- Decompile time: 14.20 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ViewportAutoplayRowSpanAttribute = require(VideoUtils.ViewportAutoplayRowSpanAttribute)
local ViewportAutoplayCellVerticalPaddingAttribute = require(VideoUtils.ViewportAutoplayCellVerticalPaddingAttribute)
local ViewportAutoplayAlignmentTypeAttribute = require(VideoUtils.ViewportAutoplayAlignmentTypeAttribute)
local ViewportAutoplayColSpanAttribute = require(VideoUtils.ViewportAutoplayColSpanAttribute)
local ViewportAutoplayCellHorizontalPaddingAttribute = require(VideoUtils.ViewportAutoplayCellHorizontalPaddingAttribute)
local ViewportAutoplayGridCellTag = require(VideoUtils.ViewportAutoplayGridCellTag)
local ReadingOrderPosition = require(VideoUtils.ReadingOrderPosition)
local AlignmentType = require(Parent.DiscoveryTypes).GameCollectionItemTypes.AlignmentType
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local u36 = {}

function u36.getTileRowSpan(a1) -- Line: 18; upvalues: ViewportAutoplayRowSpanAttribute (val); types: a1: userdata
    local Attribute = a1:GetAttribute(ViewportAutoplayRowSpanAttribute)

    if typeof(Attribute) == "number" and Attribute > 0 then
        return (math.floor(Attribute))
    end

    return 1
end

function u36.resolveOneByOneHeight(a1, a2)
    -- Line: 27
    -- upvalues: ViewportAutoplayCellVerticalPaddingAttribute (val)
    -- types: a1: userdata, a2: number
    local Attribute = a1:GetAttribute(ViewportAutoplayCellVerticalPaddingAttribute)

    if typeof(Attribute) == "number" and not (a2 < 2) then
        return (a1.AbsoluteSize.Y - Attribute * (a2 - 1)) / a2
    end

    return nil
end

function u36.isTilePinnedLeft(a1)
    -- Line: 37
    -- upvalues: ViewportAutoplayAlignmentTypeAttribute (val), AlignmentType (val)
    -- types: a1: userdata
    local Attribute = a1:GetAttribute(ViewportAutoplayAlignmentTypeAttribute)

    if Attribute == AlignmentType.LeftPin then
        return true
    end

    if Attribute == AlignmentType.RightPin then
        return false
    end

    return nil
end

function u36.getReadingOrderPositions(a1, a2, a3, a4, a5)
    -- Line: 49
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val), ReadingOrderPosition (val)
    -- types: a1: userdata, a2: number, a3: number, a4: number, a5: number?
    local Y = a1.AbsolutePosition.Y
    local Y_2 = a1.AbsoluteSize.Y

    if not (a4 <= 1) and a5 ~= nil then
        local v1 = (Y_2 - a5) / (a4 - 1)
        local v2 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
            a2 / a3 * a5
        else
            ReadingOrderPosition.getOffset(a2, a5, a3)
        local v3 = table.create(a4)
        local v4 = a4 - 1

        for i = 0, v4 do
            v3[i + 1] = Y + i * v1 + v2
        end

        return v3
    end

    return {
        if not FFlagLuaAppSduiSearchResultsVideoPreview then
            Y + a2 / a3 * Y_2
        else
            ReadingOrderPosition.get(Y, a2, Y_2, a3),
    }
end

function u36.findGridCell(a1, a2)
    -- Line: 84
    -- upvalues: ViewportAutoplayGridCellTag (val)
    -- types: a1: userdata, a2: userdata
    local Parent = a1

    while Parent do
        if Parent == a2 then
            break
        end

        if Parent:IsA("GuiObject") and Parent:HasTag(ViewportAutoplayGridCellTag) then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

function u36.getTopRowReadingOrderPositions(a1, a2)
    -- Line: 98
    -- upvalues: ViewportAutoplayColSpanAttribute (val), ViewportAutoplayCellHorizontalPaddingAttribute (val)
    -- upvalues: ReadingOrderPosition (val)
    -- types: a1: userdata, a2: number
    local Attribute = a1:GetAttribute(ViewportAutoplayColSpanAttribute)
    local Attribute_2 = a1:GetAttribute(ViewportAutoplayCellHorizontalPaddingAttribute)

    if typeof(Attribute) == "number" and not (Attribute < 2) and typeof(Attribute_2) == "number" then
        local v1, v2
        local v3 = math.floor(Attribute)
        local Y = a1.AbsoluteSize.Y
        local v4 = a1.AbsoluteSize.X + Attribute_2
        local Y_2 = a1.AbsolutePosition.Y
        local v5 = table.create(v3)
        local v6 = v3 - 1

        for i = 0, v6 do
            v1 = a1.AbsolutePosition.X + i * v4
            v2 = i + 1
            v5[v2] = {
                absoluteX = v1,
                readingOrderPosition = ReadingOrderPosition.get(Y_2, v1, Y, a2),
            }
        end

        return v5
    end

    return nil
end

function u36.computeRowAnchorOverrides(a1, a2)
    -- Line: 130
    -- upvalues: u36 (val), FFlagLuaAppSduiSearchResultsVideoPreview (val), ReadingOrderPosition (val)
    -- types: a1: table, a2: number
    local Y, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
    local v18 = {}
    local v19 = nil
    local v20 = nil
    local v21, v22 = a2, a1

    for i, j in a1, v19, v20 do
        if u36.getTileRowSpan(j) == 2 then
            v16 = u36.isTilePinnedLeft(j)

            if v16 ~= nil then
                v17 = u36.resolveOneByOneHeight(j, 2)

                if v17 ~= nil then
                    v1 = j.AbsoluteSize.Y - v17
                    Y = j.AbsolutePosition.Y
                    v2 = Y + j.AbsoluteSize.Y
                    v3 = (Y + v2) / 2
                    v4 = if not v16 then v3 else Y
                    v5 = if not v16 then v2 else v3
                    v6 = if not v16 then Y + v1 else Y
                    v7 = {}
                    v8 = {instance = j, absoluteX = j.AbsolutePosition.X, rowTop = v6}
                    v9 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                        j.AbsolutePosition.X / v21 * v17
                    else
                        ReadingOrderPosition.getOffset(j.AbsolutePosition.X, v17, v21)
                    v8.naturalOffset = v9
                    v7[1] = v8
                    v9 = nil
                    v10 = nil

                    for k, n in v22, v9, v10 do
                        if n ~= j and u36.getTileRowSpan(n) == 1 then
                            v12 = n.AbsolutePosition.Y + n.AbsoluteSize.Y / 2

                            if v4 <= v12 and v12 <= v5 then
                                v14 = {
                                    instance = n,
                                    absoluteX = n.AbsolutePosition.X,
                                    rowTop = n.AbsolutePosition.Y,
                                }
                                v15 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                                    n.AbsolutePosition.X / v21 * n.AbsoluteSize.Y
                                else
                                    ReadingOrderPosition.getOffset(n.AbsolutePosition.X, n.AbsoluteSize.Y, v21)
                                v14.naturalOffset = v15

                                table.insert(v7, v14)
                            end
                        end
                    end

                    table.sort(
                        v7,
                        function(a1, a2) -- Line: 188
                            return a1.absoluteX < a2.absoluteX
                        end
                    )

                    v8 = #v7
                    v10 = nil
                    v11 = nil

                    for m, i5 in v7, v10, v11 do
                        v13 = if not v16 then m % v8 + 1 else (m - 2) % v8 + 1
                        v18[i5.instance] = i5.rowTop + v7[v13].naturalOffset
                    end
                end
            end
        end
    end

    return v18
end

return u36