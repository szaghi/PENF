<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)"  srcset="docs/public/logo-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="docs/public/logo.svg">
  <img src="docs/public/logo.svg" alt="PENF, Tabi: an inrō worn on the road, its five tiers kept shut by an Asagi bead" width="320">
</picture>

#### *Portable numeric kinds for modern Fortran, printed, parsed and sized*

### **P**ortability **En**vironment for **F**ortran poor people

> Kind parameters for integers of 1 to 8 bytes and reals of 4 to 16, selected by range and precision and named once
> for every compiler; a format, the limits and the sizes of each kind; numbers to strings and back, exact for reals.

[![Version](https://img.shields.io/github/v/release/szaghi/PENF?label=version)](https://github.com/szaghi/PENF/releases)
[![CI](https://github.com/szaghi/PENF/actions/workflows/ci.yml/badge.svg)](https://github.com/szaghi/PENF/actions/workflows/ci.yml)
[![Matrix](https://github.com/szaghi/PENF/actions/workflows/matrix.yml/badge.svg)](https://github.com/szaghi/PENF/actions/workflows/matrix.yml)
[![Fortran](https://img.shields.io/badge/Fortran-modern-734f96?logo=fortran&logoColor=white)](https://fortran-lang.org/)
[![License: GPL v3](https://img.shields.io/badge/license-GPL%20v3-blue)](LICENSE.gpl3.md)
[![License: BSD-2](https://img.shields.io/badge/license-BSD--2--Clause-blue)](LICENSE.bsd-2.md)
[![License: BSD-3](https://img.shields.io/badge/license-BSD--3--Clause-blue)](LICENSE.bsd-3.md)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE.mit.md)

<div>
<table>
<tr>
<td><b>🔢 Portable kinds</b><br><sub><code>I1P</code>, <code>I2P</code>, <code>I4P</code>, <code>I8P</code> integers and <code>R4P</code>, <code>R8P</code>, <code>R16P</code> reals, selected by range and precision instead of by the compiler's kind numbers; <code>R16P</code> is quadruple precision in the builds that enable it. <code>R_P</code>, the default real, is chosen at build time. <a href="https://szaghi.github.io/PENF/guide/features">Features</a></sub></td>
<td><b>🔄 Numbers to strings and back</b><br><sub><code>str</code>, <code>strz</code>, <code>cton</code>, <code>bstr</code> and <code>bcton</code> for every kind, <code>str</code> for arrays too. The string of a real reads back exactly, and <code>compact=.true.</code> gives the shortest one that does. <a href="https://szaghi.github.io/PENF/guide/stringify">String conversions</a></sub></td>
</tr>
<tr>
<td><b>📐 Formats and limits</b><br><sub>A format per kind for <code>print</code> and <code>write</code> (<code>FR8P</code>, <code>FI4P</code>, ...; the reals' exact when read back), zero-padded integer formats, and the minimum, maximum and smallest values, the bits and the bytes of every kind. <a href="https://szaghi.github.io/PENF/guide/features#format-strings">Format strings</a></sub></td>
<td><b>📏 Bits, bytes and byte order</b><br><sub><code>bit_size</code> and <code>byte_size</code> extended to reals and character strings, <code>digit</code> for the digits of an integer, <code>check_endian</code> for the byte order of the machine, at run time. <a href="https://szaghi.github.io/PENF/guide/utilities">Utilities</a></sub></td>
</tr>
<tr>
<td><b>🧠 Allocations with bounds</b><br><sub><code>allocate_variable</code> allocates an array of any of the kinds, of rank 1 to 7, between the bounds you give; <code>assign_allocatable</code> allocates one with the bounds of another and copies it. <a href="https://szaghi.github.io/PENF/guide/memory">Memory management</a></sub></td>
<td><b>🧰 Pure Fortran, any build system</b><br><sub>Fortran 2003+, no dependencies; built with FoBiS, fpm, CMake or make. The 226 tests run on every push with gfortran and with LFortran, quadruple precision included. <a href="https://szaghi.github.io/PENF/guide/install">Installation</a></sub></td>
</tr>
</table>
</div>

<table>
<tr>
<td width="33%"><a href="https://szaghi.github.io/PENF/guide/features"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/public/gallery/kinds-dark.svg"><img src="docs/public/gallery/kinds.svg" alt="The kinds example prints, for R16P, R8P, R4P, I8P, I4P, I2P and I1P, the bits, the bytes, the output format and the largest value, then -1 printed with FR8P and FI4P"></picture></a><br><sub><b>Portable kinds</b>: the bits, the format and the largest value of each kind</sub></td>
<td width="33%"><a href="https://szaghi.github.io/PENF/guide/stringify"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/public/gallery/stringify-dark.svg"><img src="docs/public/gallery/stringify.svg" alt="The stringify example converts 0.1 to its exact string and to its shortest exact one, pads 42 with zeros, parses two strings, and reads back 100000 of 100000 reals exactly"></picture></a><br><sub><b>Numbers to strings</b>: exact strings, the shortest exact ones, and back</sub></td>
<td width="33%"><a href="https://szaghi.github.io/PENF/guide/utilities"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/public/gallery/bits-dark.svg"><img src="docs/public/gallery/bits.svg" alt="The bits example prints the bit and byte sizes of reals, integers and a string, the bit patterns of 1.0, -1.0 and -1, and the byte order of the machine"></picture></a><br><sub><b>Bits and bytes</b>: sizes, bit patterns and the byte order of the machine</sub></td>
</tr>
</table>

**[Full documentation](https://szaghi.github.io/PENF/)**: [start](https://szaghi.github.io/PENF/guide/) · [installation](https://szaghi.github.io/PENF/guide/install) · [features](https://szaghi.github.io/PENF/guide/features) · [string conversions](https://szaghi.github.io/PENF/guide/stringify) · [API](https://szaghi.github.io/PENF/api/)

</div>

---

## Quick start

```bash
git clone https://github.com/szaghi/PENF && cd PENF
fobis build --mode static-gnu                               # static/libpenf.a, its modules in static/mod
fobis build --mode tests-gnu && bash scripts/run_tests.sh   # the 226 test programs, in exe/
```

or the latest release with the one-line installer, into `~/.local` and usable through pkg-config (it asks for the
build system, FoBiS, fpm, CMake or make, when you do not name one; the
[installation page](https://szaghi.github.io/PENF/guide/install) has its options, CMake, make and the other compilers):

```bash
curl -fsSL https://github.com/szaghi/PENF/releases/latest/download/install.sh | bash
```

as a FoBiS dependency, in the `fobos` of your project (then `fobis fetch && fobis build`):

```ini
[dependencies]
deps_dir = src/third_party
PENF     = https://github.com/szaghi/PENF :: branch=master
```

or as an fpm dependency, in your `fpm.toml`:

```toml
[dependencies]
PENF = { git = "https://github.com/szaghi/PENF", branch = "master" }
```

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

The [guide](https://szaghi.github.io/PENF/guide/) has a page for each facility (the kinds and their formats, the
string conversions, the utilities, the allocations); the [API](https://szaghi.github.io/PENF/api/) lists every
procedure and every parameter.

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
and `I_P` (`I4P`) have their formats too, `FR_P` and `FI_P`; the
[features page](https://szaghi.github.io/PENF/guide/features) shows what each format prints.

## Authors

**[Stefano Zaghi](https://github.com/szaghi)**
> *Chief Yak Shaver & Serial Library Resurrector* — wanted seven portable kinds, and ended up writing a number-to-string library to print them

## License

PENF is available under your choice of license:

| License | SPDX | File |
|---|---|---|
| GNU General Public License v3 | `GPL-3.0-or-later` | [LICENSE.gpl3.md](LICENSE.gpl3.md) |
| BSD 2-Clause | `BSD-2-Clause` | [LICENSE.bsd-2.md](LICENSE.bsd-2.md) |
| BSD 3-Clause | `BSD-3-Clause` | [LICENSE.bsd-3.md](LICENSE.bsd-3.md) |
| MIT | `MIT` | [LICENSE.mit.md](LICENSE.mit.md) |

© [Stefano Zaghi](https://github.com/szaghi)
