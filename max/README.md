<!-- The Great TikZlings Christmas Extravaganza 2026 (Max's Files)
     https://github.com/TikZlings/Extravaganza2026/tree/main/max
     SPDX-License-Identifier: Zlib OR CC-BY-4.0+
     SPDX-FileCopyrightText: 2026 Max Chernoff
-->

ConTeXt Animation Scripts
=========================

This folder contains Max's scripts used for animation in ConTeXt. The
files [`common.lua`](common.lua) and [`common.mk`](common.mk) contain
the framework used by all the animations.


Compiling
---------

Provided that you have the necessary tools installed (`context` from
TeX Live 2026, `ffmpeg`, `bc`, and `wget`), you should just need to `cd`
to the directory for the relevant segment and run `make mode=final`. For
faster compilation, instead run `make mode=draft`.

If you're not using Max's computer, you may need to manually set the GPU
used for encoding by setting the `dri` parameter; for example:

```console
$ make dri=/dev/dri/renderD128
```

Alternatively, if you want to create the video using your own scripts,
you can compile only the PDFs by running:

```console
$ make pdf
```

Compilation should be relatively fast; for example, I can compile a
10-second long 1080p/25fps video from its TeX source in a bit over
4 seconds:

```console
$ touch greatest-of-them-all.cld
$ make mode=draft | ts -s -- '%.s'
0.000008 Compiling example.cld to example.pdf...
1.009904 system          | total runtime: 0.888 seconds of 1.017 seconds
1.010141 PDF generated: example.pdf
1.011576 Encoding video example.mp4 from example.pdf and example.oga...
4.415492 Video generated: example.mp4
```

There are a few other variables available; see [`common.mk`](common.mk)
for further details.


Hello world
-----------

The folder [`hello-world/`](hello-world/) contains a basic example on
how to use this framework; it is not a “real” segment and is therefore
not intended to be included in the final video.


The Greatest of them All
------------------------

The folder [`greatest-of-them-all/`](greatest-of-them-all/) is based off
of scene 4 from [Gert's first
storyboard](../storyboard/storyboard.PDF#page=2). The [background
picture](greatest-of-them-all/greatest-of-them-all.jpg) was taken by
[Ulrike Fischer](https://github.com/u-fischer), and the music is [“Heil
to the Chief” performed by the United States Navy
Band](https://commons.wikimedia.org/wiki/File:Four_Ruffles_and_Flourishes_and_Hail_to_the_Chief.ogg).


Licence
-------

The files in this folder are licensed under your choice of the [Zlib
licence](https://www.zlib.net/zlib_license.html) or [CC-BY, version 4.0
or greater](https://creativecommons.org/licenses/by/4.0/). These are
some of the most permissive licences available; specifically, this means
that source redistributions (`.lua`, `.mk`, and similar) should
acknowledge this repository, but binary redistributions (`.pdf`, `.mp4`,
and similar) do not have to. Note that this applies _only_ to the files
in this folder; the files in the other folders and the final compilation
video are authored by the others, so you'll need to check with them
before reuse.
