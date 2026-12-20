-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads["Squad.storybook"]
-- Decompile time: 4.56 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)

UIBlox.init(require(Parent.Dev.RobloxAppUIBloxConfig))

local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local dependencies = require(Squads.dependencies)
local Cryo = dependencies.Cryo
local Foundation = dependencies.Foundation
local Roact = dependencies.Roact
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider

Roact.setGlobalConfig({propValidation = true, elementTracing = true})

local u36 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u40 = {language = "en-us"}

local function useCreateOverlay(a1) -- Line: 44; upvalues: React (val); types: a1: table
    local u6 = React.useRef(Instance.new("Frame"))

    if u6.current.Parent ~= a1.focus then
        u6.current.Parent = a1.focus
    end

    React.useEffect(
        function() -- Line: 52; upvalues: u6 (val)
            u6.current.Size = UDim2.fromScale(1, 1)
            u6.current.BackgroundTransparency = 1

            return function() -- Line: 56; upvalues: u6 (upval)
                u6.current:Destroy()
            end
        end,
        {}
    )

    return u6.current
end

return {
    name = "Squads",
    storyRoot = Squads,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 68; upvalues: Cryo (val), u40 (val)
        return Cryo.Dictionary.join(
            a1,
            {
                controls = Cryo.Dictionary.join(
                    u40,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1)
        -- Line: 72
        -- upvalues: useCreateOverlay (val), u36 (val), Roact (val), Foundation (val), AppStyleProvider (val)
        -- upvalues: mockLocale (val)
        return function(a1_2)
            -- Line: 73
            -- upvalues: useCreateOverlay (upval), u36 (upval), Roact (upval), Foundation (upval)
            -- upvalues: AppStyleProvider (upval), mockLocale (upval), a1 (val)
            local v1 = useCreateOverlay(a1_2)
            local Default = a1_2 and u36[a1_2.theme] or u36.Default

            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    Roact.createElement(
                        Foundation.FoundationProvider,
                        {device = "Desktop", colorMode = Default.themeName, overlayGui = v1},
                        {
                            Roact.createElement(
                                AppStyleProvider,
                                {style = Default},
                                {Child = mockLocale(a1, a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}