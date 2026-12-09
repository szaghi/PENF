---
layout: home

hero:
  name: PENF
  text: Portable numeric kinds for modern Fortran, printed, parsed and sized
  tagline: "Portability Environment for Fortran poor people: Kind parameters for integers of 1 to 8 bytes and reals of 4 to 16, selected by range and precision and named once for every compiler; a format, the limits and the sizes of each kind; numbers to strings and back, exact for reals."
  image:
    light: /logo.svg
    dark: /logo-dark.svg
    alt: PENF (Portability Environment for Fortran poor people), Tabi, an inrō worn on the road, its five tiers kept shut by an Asagi bead
  actions:
    - theme: brand
      text: Quick start
      link: /guide/install
    - theme: alt
      text: Reference
      link: /guide/features
    - theme: alt
      text: API
      link: /api/
    - theme: alt
      text: View on GitHub
      link: https://github.com/szaghi/PENF

features:
  - icon:
      light: /icons/integer-kinds.svg
      dark: /icons/integer-kinds-dark.svg
      width: 44
      height: 44
    title: Portable kinds
    details: I1P, I2P, I4P, I8P integers and R4P, R8P, R16P reals, selected by range and precision instead of by the compiler's kind numbers; R16P is quadruple precision in the builds that enable it. R_P, the default real, is chosen at build time.
    link: /guide/features
    linkText: Features
  - icon:
      light: /icons/number-to-string.svg
      dark: /icons/number-to-string-dark.svg
      width: 44
      height: 44
    title: Numbers to strings and back
    details: str, strz, cton, bstr and bcton for every kind, str for arrays too. The string of a real reads back exactly, and compact=.true. gives the shortest one that does.
    link: /guide/stringify
    linkText: String conversions
  - icon:
      light: /icons/format-strings.svg
      dark: /icons/format-strings-dark.svg
      width: 44
      height: 44
    title: Formats and limits
    details: A format per kind for print and write (FR8P, FI4P, ...; the reals' exact when read back), zero-padded integer formats, and the minimum, maximum and smallest values, the bits and the bytes of every kind.
    link: /guide/features#format-strings
    linkText: Format strings
  - icon:
      light: /icons/endianness.svg
      dark: /icons/endianness-dark.svg
      width: 44
      height: 44
    title: Bits, bytes and byte order
    details: bit_size and byte_size extended to reals and character strings, digit for the digits of an integer, check_endian for the byte order of the machine, at run time.
    link: /guide/utilities
    linkText: Utilities
  - icon:
      light: /icons/memory.svg
      dark: /icons/memory-dark.svg
      width: 44
      height: 44
    title: Allocations with bounds
    details: allocate_variable allocates an array of any of the kinds, of rank 1 to 7, between the bounds you give; assign_allocatable allocates one with the bounds of another and copies it.
    link: /guide/memory
    linkText: Memory management
  - icon:
      light: /icons/limits.svg
      dark: /icons/limits-dark.svg
      width: 44
      height: 44
    title: Pure Fortran, any build system
    details: Fortran 2003+, no dependencies; built with FoBiS, fpm, CMake or make. The 226 tests run on every push with gfortran and with LFortran, quadruple precision included.
    link: /guide/install
    linkText: Installation
---

<script setup>
import { VPTeamMembers } from 'vitepress/theme-without-fonts'

const authors = [
  {
    avatar: 'https://github.com/szaghi.png',
    name: 'Stefano Zaghi',
    title: 'Chief Yak Shaver & Serial Library Resurrector',
    desc: 'Wanted seven portable kinds, and ended up writing a number-to-string library to print them.',
    links: [{ icon: 'github', link: 'https://github.com/szaghi' }],
  },
]
</script>

## Quick start

Build it from the sources, install the latest release, or add it to the dependencies of your project (PENF has none
of its own):

::: code-group

```bash [From the sources]
git clone https://github.com/szaghi/PENF && cd PENF
fobis build --mode static-gnu                               # static/libpenf.a, its modules in static/mod
fobis build --mode tests-gnu && bash scripts/run_tests.sh   # the 226 test programs, in exe/
```

```bash [One-line installer]
# the latest release into ~/.local, usable through pkg-config; it asks for the build system
# (FoBiS, fpm, CMake or make) when you do not name one
curl -fsSL https://github.com/szaghi/PENF/releases/latest/download/install.sh | bash
```

```ini [FoBiS dependency]
[dependencies]
deps_dir = src/third_party
PENF     = https://github.com/szaghi/PENF :: branch=master
```

```toml [fpm dependency]
[dependencies]
PENF = { git = "https://github.com/szaghi/PENF", branch = "master" }
```

:::

A real printed with the format of its kind, converted to strings and back, and sized:

```fortran
use penf
real(R8P)    :: x
integer(I8P) :: n

x = 0.1_R8P
print FR8P, x                           !  0.10000000000000001E+000: the format of R8P, exact when read back
print '(A)', str(n=x, compact=.true.)   ! +0.1: the shortest string read back exactly
n = cton(str='-15', knd=1_I8P)          ! -15: the kind of knd selects the kind of the result
print '(A)', strz(n=42_I4P, nz_pad=6)   ! 000042
print '(A)', bstr(n=1._R4P)             ! 00111111100000000000000000000000: the bits of 1.0 in R4P
print '(I0)', bit_size(1._R8P)          ! 64: bit_size, extended to reals
```

The [guide](./guide/) has a page for each facility (the kinds and their formats, the
[string conversions](./guide/stringify), the [utilities](./guide/utilities), the [allocations](./guide/memory)); the
[installation](./guide/install) page has every way to build PENF; the [API](./api/) lists every procedure and every
parameter.

## Gallery

What the three examples of `docs/examples/src` print, built with gfortran on the CPU: `scripts/gallery.sh` builds and
runs them and renders these windows from their outputs.

<div class="penf-gallery">

<figure>

[![The kinds example prints, for R16P, R8P, R4P, I8P, I4P, I2P and I1P, the bits, the bytes, the output format and the largest value, then -1 printed with FR8P and FI4P](/gallery/kinds.svg){.light-only}![The kinds example prints, for R16P, R8P, R4P, I8P, I4P, I2P and I1P, the bits, the bytes, the output format and the largest value, then -1 printed with FR8P and FI4P](/gallery/kinds-dark.svg){.dark-only}](/guide/features)

<figcaption>

**[Portable kinds](/guide/features)**: the bits, the format and the largest value of each kind, then -1 printed with two of
the formats.

</figcaption>
</figure>

<figure>

[![The stringify example converts 0.1 to its exact string and to its shortest exact one, pads 42 with zeros, parses two strings, and reads back 100000 of 100000 reals exactly](/gallery/stringify.svg){.light-only}![The stringify example converts 0.1 to its exact string and to its shortest exact one, pads 42 with zeros, parses two strings, and reads back 100000 of 100000 reals exactly](/gallery/stringify-dark.svg){.dark-only}](/guide/stringify)

<figcaption>

**[Numbers to strings](/guide/stringify)**: the exact string of a real, the shortest exact one, zero padding, parsing, and
100000 reals read back exactly.

</figcaption>
</figure>

<figure>

[![The bits example prints the bit and byte sizes of reals, integers and a string, the bit patterns of 1.0, -1.0 and -1, and the byte order of the machine](/gallery/bits.svg){.light-only}![The bits example prints the bit and byte sizes of reals, integers and a string, the bit patterns of 1.0, -1.0 and -1, and the byte order of the machine](/gallery/bits-dark.svg){.dark-only}](/guide/utilities)

<figcaption>

**[Bits and bytes](/guide/utilities)**: the sizes of reals, integers and strings, bit patterns, and the byte order of the
machine.

</figcaption>
</figure>

</div>

## Kinds and formats

| Kind | Range | Precision | Bits | Format |
|------|-------|-----------|------|--------|
| `R16P` | $[10^{-4931},\ 10^{+4931}-1]$ | 33 digits | 128 | `FR16P = '(E45.36E4)'` |
| `R8P` | $[10^{-307},\ 10^{+307}-1]$ | 15 digits | 64 | `FR8P = '(E25.17E3)'` |
| `R4P` | $[10^{-37},\ 10^{+37}-1]$ | 6 digits | 32 | `FR4P = '(E16.9E2)'` |
| `I8P` | $[-2^{63},\ +2^{63}-1]$ | | 64 | `FI8P = '(I20)'` |
| `I4P` | $[-2^{31},\ +2^{31}-1]$ | | 32 | `FI4P = '(I11)'` |
| `I2P` | $[-2^{15},\ +2^{15}-1]$ | | 16 | `FI2P = '(I6)'` |
| `I1P` | $[-2^{7},\ +2^{7}-1]$ | | 8 | `FI1P = '(I4)'` |

Without quadruple precision (a build without `PENF_R16P`), `R16P` is `R8P`. The defaults `R_P` (chosen at build time)
and `I_P` (`I4P`) have their formats too, `FR_P` and `FI_P`; the [features page](./guide/features) shows what each
format prints.

## Authors

<VPTeamMembers size="medium" :members="authors" />

Contributions are welcome: see the [Contributing](./guide/contributing) page.

## License

PENF is available under your choice of license:

| License | SPDX | File |
|---|---|---|
| GNU General Public License v3 | `GPL-3.0-or-later` | [LICENSE.gpl3.md](https://github.com/szaghi/PENF/blob/master/LICENSE.gpl3.md) |
| BSD 2-Clause | `BSD-2-Clause` | [LICENSE.bsd-2.md](https://github.com/szaghi/PENF/blob/master/LICENSE.bsd-2.md) |
| BSD 3-Clause | `BSD-3-Clause` | [LICENSE.bsd-3.md](https://github.com/szaghi/PENF/blob/master/LICENSE.bsd-3.md) |
| MIT | `MIT` | [LICENSE.mit.md](https://github.com/szaghi/PENF/blob/master/LICENSE.mit.md) |

© [Stefano Zaghi](https://github.com/szaghi)
