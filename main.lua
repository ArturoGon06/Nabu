
-- Miletones --
-- Nabu MK1 June, 6th, 2026 01:03 PM
-- Nabu is able to make path to nabu in ~ and make a notes folder and notes!!!!!!

local home = os.getenv("HOME")
local nabu_root = home .. "/nabu"

local action = arg[1]
local object = arg[2]

if action == "mk" and object == "note" then
  local note_name = table.concat(arg, " ", 3)
  local filename = note_name:lower():gsub("%s+", "_") .. ".md"

  local folder = nabu_root .. "/notes"
  local filepath = folder .. "/" .. filename

  os.execute("mkdir -p " .. folder)

  local file = io.open(filepath. "w")
  if not file then
    print("Failed to create note: " .. filepath)
    return
  end 
  
  file:write("# " .. note_name .. "\n")
  file:close()

  print("Created Note: " .. filepath)
end



