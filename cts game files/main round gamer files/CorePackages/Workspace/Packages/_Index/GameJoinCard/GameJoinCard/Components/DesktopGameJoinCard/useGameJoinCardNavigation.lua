-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.DesktopGameJoinCard.useGameJoinCardNavigation
-- Decompile time: 5.40 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local FFlagBlockEDPClickthrough = (require(Parent.SharedFlags)).FFlagBlockEDPClickthrough

return function(a1, a2, a3) -- Line: 7; upvalues: React (val), FFlagBlockEDPClickthrough (val); types: a2: boolean
    local v1, u7 = React.useState(false)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 10; upvalues: a1 (val), u7 (val)
            if not a1 then
                u7(false)
                return
            end

            local GuiService = game:GetService("GuiService")

            local function checkFocus() -- Line: 16; upvalues: GuiService (val), u7 (upval), a1 (upval)
                local SelectedCoreObject = GuiService.SelectedCoreObject
                local v1 = u7
                local v2 = false

                if SelectedCoreObject ~= nil then
                    v2 = if SelectedCoreObject == a1 then
                        SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil
                    else
                        SelectedCoreObject:IsDescendantOf(a1)
                            and SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil
                end

                v1(v2)
            end

            local SelectedCoreObject = GuiService.SelectedCoreObject
            local v1 = u7
            local v2 = false

            if SelectedCoreObject ~= nil then
                v2 = if SelectedCoreObject == a1 then
                    SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil
                else
                    SelectedCoreObject:IsDescendantOf(a1)
                        and SelectedCoreObject:FindFirstAncestorOfClass("CoreGui") ~= nil
            end

            v1(v2)

            local u40 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(checkFocus)

            return function() -- Line: 26; upvalues: u40 (val)
                u40:Disconnect()
            end
        end,
        v2
    )

    v2 = {a1, a2}
    React.useEffect(
        function() -- Line: 31; upvalues: a2 (val), a1 (val), a3 (val), FFlagBlockEDPClickthrough (upval)
            if not a2 or not a1 then
                return
            end

            local current = a3.current

            if not current then
                return
            end

            local Content = current:FindFirstChild("Content", true)

            if not Content then
                return
            end

            local function wireNavigation()
                -- Line: 47
                -- upvalues: FFlagBlockEDPClickthrough (upval), a1 (upval), Content (val)
                if FFlagBlockEDPClickthrough then
                    local PlatformName = a1:FindFirstChild("PlatformName", true)

                    if PlatformName then
                        Content.NextSelectionDown = PlatformName
                        PlatformName.NextSelectionUp = Content
                    end

                    return
                end

                local Thumbnail = a1:FindFirstChild("Thumbnail", true)
                local GameName = a1:FindFirstChild("GameName", true)
                local PlatformName_2 = a1:FindFirstChild("PlatformName", true)

                if Thumbnail then
                    Content.NextSelectionDown = Thumbnail
                    Thumbnail.NextSelectionUp = Content
                end

                if GameName then
                    GameName.NextSelectionUp = Content
                end

                if PlatformName_2 then
                    PlatformName_2.NextSelectionUp = if not GameName then Content else GameName

                    if GameName then
                        GameName.NextSelectionDown = PlatformName_2
                    end
                end
            end

            wireNavigation()

            local u17 = a1.DescendantAdded:Connect(wireNavigation)

            return function()
                -- Line: 78
                -- upvalues: u17 (val), Content (val), FFlagBlockEDPClickthrough (upval), a1 (upval)
                u17:Disconnect()

                if Content and Content.Parent then
                    Content.NextSelectionDown = nil
                end

                if not FFlagBlockEDPClickthrough then
                    local Thumbnail = a1:FindFirstChild("Thumbnail", true)

                    if Thumbnail and Thumbnail.Parent then
                        Thumbnail.NextSelectionUp = nil
                    end

                    local GameName = a1:FindFirstChild("GameName", true)

                    if GameName and GameName.Parent then
                        GameName.NextSelectionUp = nil
                        GameName.NextSelectionDown = nil
                    end
                end

                local PlatformName = a1:FindFirstChild("PlatformName", true)

                if PlatformName and PlatformName.Parent then
                    PlatformName.NextSelectionUp = nil
                    PlatformName.NextSelectionDown = nil
                end
            end
        end,
        v2
    )

    return v1
end