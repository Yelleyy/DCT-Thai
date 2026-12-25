-- Player settings of the Thai translation (set in ModRack Launcher, stored in config.json):
--   font       which Thai font the game uses
--   text_size  size of the Thai letters in percent
-- Both are read when the game starts.
local FONTS = {
  itim = "Itim-Regular.ttf",
  ibmplex = "IBMPlexSansThai-Regular.ttf",
  sarabun = "Sarabun-Regular.ttf",
  prompt = "Prompt-Regular.ttf",
}

local cfg = DCT.config({ font = "itim", text_size = 100 })
local choice = FONTS[cfg.font] and cfg.font or "itim"
local size = tonumber(cfg.text_size)
if not size or size < 90 or size > 120 then size = 100 end

local function read(path)
  local f = io.open(path, "rb")
  if not f then return nil end
  local data = f:read("a")
  f:close()
  return data
end

-- Font: the ModKit loads "font.ttf" (see mod.json) after the mods are loaded, so put the chosen font there now.
local function choose_font()
  local target = DCT.mod.dir .. "/font.ttf"
  local data = read(DCT.mod.dir .. "/fonts/" .. FONTS[choice])
  if not data then return DCT.warn("font %s is missing, keeping the current one", FONTS[choice]) end
  if read(target) ~= data then
    local f, e = io.open(target, "wb")
    if not f then return DCT.warn("can't write font.ttf: %s", tostring(e)) end
    f:write(data)
    f:close()
  end
  DCT.log("font: %s", choice)
end
choose_font()

-- Size: the scaling factor of the game font's fallback typeface, which only draws the letters the game's own font
-- does not have (the Thai ones). 100 % leaves the game untouched.
if size ~= 100 then
  local factor = size / 100
  DCT.every(500, function()
    local font = StaticFindObject("/Game/DCT/UI/Fonts/F_DCT_UI.F_DCT_UI")
    if not font or not font:IsValid() then return end
    local fallback = font.CompositeFont.FallbackTypeface
    if math.abs(fallback.ScalingFactor - factor) < 0.001 then return end
    fallback.ScalingFactor = factor
    DCT.log("text size: %d %%", math.floor(size + 0.5))
    -- Already in Thai: switch there and back so the texts on screen are drawn anew, as the ModKit does for the font.
    local lib = StaticFindObject("/Script/Engine.Default__KismetInternationalizationLibrary")
    if lib and lib:IsValid() and lib:GetCurrentLanguage():ToString():lower() == "th" then
      lib:SetCurrentLanguageAndLocale("en", false)
      lib:SetCurrentLanguageAndLocale("th", false)
    end
  end)
end
