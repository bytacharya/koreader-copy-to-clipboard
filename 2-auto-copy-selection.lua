local Device = require("device")
local ReaderHighlight = require("apps/reader/modules/readerhighlight")
local util = require("util")
local _ = require("gettext")

local SETTING_KEY = "auto_copy_selected_text"

local function copySelection(self)
    if not G_reader_settings:nilOrTrue(SETTING_KEY) then
        return
    end
    local raw_text = self.selected_text and self.selected_text.text
    if type(raw_text) ~= "string" or raw_text == "" then
        return
    end
    local text = util.cleanupSelectedText(raw_text)
    if text and text ~= "" and Device.input and Device.input.setClipboardText then
        Device.input.setClipboardText(text)
    end
end

local orig_onShowHighlightMenu = ReaderHighlight.onShowHighlightMenu
function ReaderHighlight:onShowHighlightMenu(...)
    self._auto_copied_this_hold = true
    copySelection(self)
    return orig_onShowHighlightMenu(self, ...)
end

local orig_onHoldRelease = ReaderHighlight.onHoldRelease
function ReaderHighlight:onHoldRelease(...)
    self._auto_copied_this_hold = false
    local ret = orig_onHoldRelease(self, ...)
    if not self._auto_copied_this_hold then
        copySelection(self)
    end
    return ret
end

local orig_addToMainMenu = ReaderHighlight.addToMainMenu
function ReaderHighlight:addToMainMenu(menu_items)
    orig_addToMainMenu(self, menu_items)
    if menu_items.highlight_options and menu_items.highlight_options.sub_item_table then
        table.insert(menu_items.highlight_options.sub_item_table, 1, {
            text = _("Auto-copy selected text"),
            checked_func = function()
                return G_reader_settings:nilOrTrue(SETTING_KEY)
            end,
            callback = function()
                G_reader_settings:flipNilOrTrue(SETTING_KEY)
            end,
            separator = true,
        })
    end
end
