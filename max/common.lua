-- The Great TikZlings Christmas Extravaganza 2026 (Max's Files)
-- https://github.com/TikZlings/Extravaganza2026/tree/main/max
-- SPDX-License-Identifier: Zlib OR CC-BY-4.0+
-- SPDX-FileCopyrightText: 2026 Max Chernoff

----------------
--- Preamble ---
----------------

-- Module table.
local X <const> = {}

-- Shorthands
local bp     <const> = string.formatters["%0.5fbp"] --- @type fun(n:number):string
local ctx    <const> = context
local _mp    <const> = ctx.metafun --- @type fun(s: string, ...: any): nil
local unpack <const> = table.unpack
local yield  <const> = coroutine.yield
local insert <const> = table.insert
local round  <const> = math.round

-- Get the document parameters
X.frame_rate = document.getargument("frame-rate") --- @type number
X.height = document.getargument("height") --- @type number
X.width = document.getargument("width") --- @type number
X.draft_mode = document.getargument("mode") == "draft"

-- Setup the page
ctx.setupcolors {
    state = "start",
    pagecolormodel = "auto",
}

ctx.defineoverlay({ "background" }, { "<missing>" })

--- Set the page background.
--- @param background string The page background.
function X.set_background(background)
    ctx.defineoverlay({ "background" }, { background })
end

ctx.setupMPpage {
    width = bp(X.width),
    height = bp(X.height),
    background = "background",
    pagestate = "start",
}

ctx.setupbodyfont { "plex", "sans", bp(X.height / 32) }

--- Function used to draw each page
X.every_page = {  --- @type { before: (fun():nil)[], after: (fun():nil)[] }
    before = {},
    after = {},
}

--- Variables to make available in MetaPost code.
--- @type { [string]: string|number }
X.var = {}


--- The frame number
X.var.frame = 0

--- Render a single page.
--- @param func fun():nil The function to render the page.
--- @return nil
function X.page(func)
    X.var.frame = X.var.frame + 1
    ctx.startMPpage()
        -- Draw the before functions
        for _, before_func in ipairs(X.every_page.before) do
            before_func()
        end

        -- Draw the page's content
        func()

        -- Align everything properly
        _mp [[
            setbounds currentpicture to unitsquare
                xyscaled (wd, ht)
                shifted (-wd/2, -ht/2)
            ;
        ]]

        -- Draw the after functions
        for _, after_func in ipairs(X.every_page.after) do
            after_func()
        end
    ctx.stopMPpage()
end

local _included_image_counter = 0
--- Include an image only once, and reuse it thereafter.
--- @param path string The path to the image file.
--- @param width number? The width of the image in sp.
--- @param height number? The height of the image in sp.
--- @param tex boolean? Whether to return TeX or MetaPost code. Defaults to MP.
--- @return string cmd A command to include the image.
function X.include_image(path, width, height, tex)
    _included_image_counter = _included_image_counter + 1

    ctx.savebox(
        "included-image",
        tostring(_included_image_counter),
        ctx.delayed.externalfigure(
            { path },
            {
                width = width,
                height = height,
            }
        )
    )

    local cmd = ([[\foundbox{included-image}{%i}]]):format(_included_image_counter)
    if tex then
        return ("{%s}"):format(cmd)
    else
        return ([[image(draw textext("%s"))]]):format(cmd)
    end
end

--- Draw MetaPost code.
--- @param code string The MetaPost code to draw.
--- @param extra_vars { [string]: string|number }? Extra variables.
--- @return nil
function X.mp(code, extra_vars)
    code = utilities.templates.replace(
        code, table.merged(X.var, extra_vars or {})
    )
    _mp(code)
end

-- Set up MetaPost
ctx.startMPinitializations()
    -- Define the width and height variables
    _mp("numeric wd ; wd := %0.5f ;", X.width)
    _mp("numeric ht ; ht := %0.5f ;", X.height)
ctx.stopMPinitializations()

--- Checks if a number is finite.
--- @param x number The number to check.
--- @return boolean is_finite
local function is_finite(x)
    return math.abs(x) < math.huge
end

-------------------------
--- Animation Helpers ---
-------------------------

--- Gets a random float in a range
--- @param min number Minimum value
--- @param max number Maximum value
--- @return number - A random float between min and max
function X.random_float(min, max)
    return min + math.random() * (max - min)
end

--- Zips multiple iterators together
--- @param ... fun():number iterators to zip
--- @return fun():number ... An iterator that yields tuples of values from the input iterators
function X.zip(...)
    local iterators = { ... }
    return coroutine.wrap(function()
        while true do
            local results = {}
            for i, iterator in ipairs(iterators) do
                local value = iterator()
                if value == nil then
                    return
                end
                results[i] = value
            end
            yield(unpack(results))
        end
    end)
end

--- Chains multiple iterators together
--- @param ... fun():number iterators to chain
--- @return fun():number ... An iterator that yields values from the input iterators in sequence
function X.chain(...)
    local iterators = { ... }
    return coroutine.wrap(function()
        for _, iterator in ipairs(iterators) do
            while true do
                local values = { iterator() }
                if values[1] == nil then
                    break
                end
                yield(unpack(values))
            end
        end
    end)
end

--- A no-op iterator that yields a constant indefinitely
--- @return fun(): number - An iterator that yields a constant value
function X.constant(value)
    return coroutine.wrap(function()
        while true do
            yield(value)
        end
    end)
end

--- Iterator that animates a value
--- @param duration number The duration in seconds
--- @param animation fun(time_ratio: number): number The animation function
--- @return fun(): number - An iterator that yields the animated values
function X.animate(duration, animation)
    return coroutine.wrap(function()
        local total_frames = duration * X.frame_rate
        for frame = 0, total_frames - 1 do
            local time_ratio = frame / (total_frames - 1)
            if not is_finite(time_ratio) then
                time_ratio = 0
            end
            yield(animation(time_ratio))
        end
    end)
end

-- Easing functions
--- @type { [string]: fun(time_ratio: number): number }
X.ease_functions = {}

--- Linear easing
function X.ease_functions.linear(time_ratio)
    return time_ratio
end

--- Cosine easing
function X.ease_functions.cosine(time_ratio)
    return (1 - math.cos(math.pi * time_ratio)) / 2
end

--- Approximation of the default CSS "ease" function
function X.ease_functions.css(time_ratio)
    if time_ratio < 0.209974 then
        return 0.292549*time_ratio + 7.43522*time_ratio^2 - 7.69039*time_ratio^3
    else
        return 3.08066 - 0.823602*time_ratio - 1.92432/(0.530732 + time_ratio)
    end
end

--- Inverse of the CSS "ease" function
function X.ease_functions.inv_css(time_ratio)
    return 1 - X.ease_functions.css(1 - time_ratio)
end

--- Animation function that eases between two values
--- @param start_value number The starting value
--- @param end_value number The ending value
--- @param ease string The easing function to use
--- @return fun(time_ratio: number): number - The animation function
function X.range(start_value, end_value, ease)
    local ease_function = X.ease_functions[ease]
    if not ease_function then
        error("Unknown easing function: " .. ease)
    end

    local relative_end_value = end_value - start_value
    return function(time_ratio)
        local delta = relative_end_value * ease_function(time_ratio)
        return start_value + delta
    end
end

-- Synchronize the animation with the audio.
local beats <const> = { [0] = 0 }  --- @type number[]
X.notes = {}  --- @type { start: number, stop: number, duration: number, pitch: integer }[]

if file.is_readable(file.addsuffix(tex.jobname, "notes")) then
    local data = assert(io.loaddata(file.addsuffix(tex.jobname, "notes")))
    for pitch, start, stop in data:gmatch("(%S+)\t(%S+)\t(%S+)\n") do
        insert(beats, tonumber(start))
        insert(X.notes, {
            start    = tonumber(start),
            stop     = tonumber(stop),
            duration = tonumber(stop) - tonumber(start),
            pitch    = math.tointeger(pitch),
        })
    end
end
insert(beats, math.huge)

--- Get the duration between two notes
--- @param start integer The starting note index
--- @param stop integer The ending note index
--- @return number seconds The duration between the two notes
function X.beats(start, stop)
    return round((beats[stop] - beats[start]) * X.frame_rate) / X.frame_rate
end


---------------------
--- Document Body ---
---------------------

sandbox.registerrunner {
    name     = "pdflatex",
    program  = "pdflatex",
    template = "%filename%",
    checkers = {
        filename = "readable",
        path     = "string",
    }
}

--- Compiles a LaTeX document with the given body content.
--- @param body string The content of the document body.
--- @param width number? The width of the image in sp.
--- @param height number? The height of the image in sp.
--- @return string cmd A TeX command to include the image.
function X.latex(body, width, height)
    local contents = ([[
        \documentclass[tikz]{standalone}
        \usepackage{xcolor, tikzducks, tikzlings, bearwear}

        \begin{document}
            \begin{tikzpicture}
                %s
            \end{tikzpicture}
        \end{document}
    ]]):format(body)

    buffers.assign("latex_body", contents)
    local path = buffers.run("latex_body", false, "pdflatex", "pdf")

    return X.include_image(path, width, height)
end

--- Runs the main document body.
--- @param func fun():nil The function to run for the document body.
function X.main(func)
    ctx.starttext()
    ctx.stepwise(function()
        local ok, err = xpcall(func, debug.traceback)
        if not ok then
            print(err)
            error("Error in main function")
        end
    end)
    ctx.stoptext()
end

-- Label the notes and draw the grid when in draft mode.
if X.draft_mode then
    local note_index = 0
    insert(X.every_page.after, function()
        while X.var.frame / X.frame_rate >= beats[note_index + 1] do
            note_index = note_index + 1
        end
        X.mp([[
            defaultfont := "\truefontname{SansBold}*default" ;
            draw textext("%note_index%") scaled 5 ;

            for i = -5 step 2 until 5:
                numeric y ; y := i * 0.1 ht ;
                draw (-0.5 wd, y) -- (0.5 wd, y) ;
                draw thelabel.rt (i, (-0.5 wd, y)) withcolor white ;
                draw thelabel.lft(i, ( 0.5 wd, y)) withcolor white ;
            endfor ;

            for i = -5 step 2 until 5:
                numeric x ; x := i * 0.1 wd ;
                draw (x, -0.5 ht) -- (x, 0.5 ht) ;
                draw thelabel.bot(i, (x,  0.5 ht)) withcolor white ;
                draw thelabel.top(i, (x, -0.5 ht)) withcolor white ;
            endfor ;

        ]], { note_index = note_index })
    end)
end

-- Return the module table.
return X
