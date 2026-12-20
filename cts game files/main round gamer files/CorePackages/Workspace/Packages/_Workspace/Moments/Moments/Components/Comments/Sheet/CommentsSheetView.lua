-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Sheet.CommentsSheetView
-- Decompile time: 5.88 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local useComposedRef = ReactUtils.useComposedRef
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local CommentsComposerContainer = require(Moments.Components.Comments.Composer.CommentsComposerContainer)
local CommentsPanelBodyContainer = require(Moments.Components.Comments.Panel.CommentsPanelBody.CommentsPanelBodyContainer)
local SheetShim = require(Moments.Components.SheetShim)
local CommentsSheetSnapPoints = require(script.Parent.CommentsSheetSnapPoints)
local FFlagMomentsCommentsSheetFocusNavigation = require(Moments.Flags.FFlagMomentsCommentsSheetFocusNavigation)
local FFlagMomentsCommentsAttachSheetScroller = require(Moments.Flags.FFlagMomentsCommentsAttachSheetScroller)

local function sizeContentForList(a1) -- Line: 42; types: a1: userdata?
    if a1 ~= nil then
        a1.AutomaticSize = Enum.AutomaticSize.None
    end
end

local function sizeContentToFit(a1) -- Line: 48; types: a1: userdata?
    if a1 ~= nil then
        a1.AutomaticSize = Enum.AutomaticSize.Y
    end
end

local function useTopSnapPointReporter(a1)
    -- Line: 56
    -- upvalues: React (val), CommentsSheetSnapPoints (val)
    -- types: a1: function
    local u4 = React.useRef(nil)
    return React.useCallback(
        function(a1_2)
            -- Line: 58
            -- upvalues: u4 (val), CommentsSheetSnapPoints (upval), a1 (val)
            -- types: a1_2: userdata?
            if u4.current ~= nil then
                u4.current:Disconnect()

                u4.current = nil
            end

            if a1_2 ~= nil then
                u4.current = (a1_2:GetPropertyChangedSignal("ScrollingEnabled")):Connect(function()
                    -- Line: 64
                    -- upvalues: a1_2 (val), CommentsSheetSnapPoints (upval), a1 (upval)
                    if a1_2.ScrollingEnabled then
                        local v1 = #CommentsSheetSnapPoints
                        a1(CommentsSheetSnapPoints[v1], v1)
                    end
                end)
            end
        end,
        {a1}
    )
end

return function(a1)
    -- Line: 74
    -- upvalues: useTopSnapPointReporter (val), useComposedRef (val), FFlagMomentsCommentsAttachSheetScroller (val)
    -- upvalues: sizeContentForList (val), sizeContentToFit (val), FFlagMomentsCommentsSheetFocusNavigation (val)
    -- upvalues: useFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val), React (val), SheetShim (val)
    -- upvalues: DialogSize (val), CommentsSheetSnapPoints (val), Sheet (val), Text (val), View (val)
    -- upvalues: CommentsPanelBodyContainer (val), CommentsComposerContainer (val)
    -- types: a1: table
    local v1 = useComposedRef(useComposedRef(a1.scrollingFrameRef, (useTopSnapPointReporter(a1.onSnapPointChanged))), if not FFlagMomentsCommentsAttachSheetScroller then if not a1.isListDisplayed then sizeContentToFit else sizeContentForList else a1.onScrollingFrameChanged)
    local v2 = nil

    if FFlagMomentsCommentsSheetFocusNavigation then
        v2 = useFocusRoot({
            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
            isFocusable = a1.isOpen,
        })
    end

    return React.createElement(
        SheetShim.Root,
        {
            hideBackdrop = true,
            testId = "moments-comments-sheet",
            isOpen = a1.isOpen,
            onClose = a1.onClose,
            onSnapPointChanged = a1.onSnapPointChanged,
            onContentInsetChanged = a1.onContentInsetChanged,
            size = DialogSize.Medium,
            snapPoints = CommentsSheetSnapPoints,
            ref = v2,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                {hasCloseAffordance = true},
                {
                    Title = React.createElement(
                        Text,
                        {tag = "auto-xy text-heading-small content-emphasis", Text = a1.title}
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                {
                    scrollingFrameRef = v1,
                    isContentFullBleed = if not FFlagMomentsCommentsAttachSheetScroller then nil else a1.isListDisplayed,
                },
                {
                    ContentSlot = React.createElement(
                        View,
                        {
                            testId = "moments-comments-content-slot",
                            tag = {
                                ["size-full"] = not FFlagMomentsCommentsAttachSheetScroller and a1.isListDisplayed,
                                ["size-full-0 auto-y"] = FFlagMomentsCommentsAttachSheetScroller or not a1.isListDisplayed,
                            },
                        },
                        {
                            PanelBody = React.createElement(CommentsPanelBodyContainer, a1.panelBodyProps),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {ref = a1.actionsRef},
                {
                    ComposerSlot = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y", testId = "moments-comments-composer-slot"},
                        {
                            Composer = if a1.composerProps == nil then
                                nil
                            else
                                React.createElement(CommentsComposerContainer, a1.composerProps),
                        }
                    ),
                }
            ),
        }
    )
end