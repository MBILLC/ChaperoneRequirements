# Changelog

## v0.23.0 — 2026-12-04

- `requirement def RegionFraction`: a spatial measure, *<state> shall be ... over at least / at most <p> % of the region*, with `lower` and `upper` (percent quantities, `ScalarQuantityValue`: `5 [%]`) and the checked state as its `require constraint`, as `AccumulatedDuration` bounds a state's time. "The region" is that of the field KPI the state reads (a `FieldKpi`'s `region`). Chaperone evaluates it in Python over a field trace whose places carry weights (each node's tributary volume, each CFD face's area): per run, the weighted fraction of the region where the state holds, held to the limits; a field without weights, a cloud of design points and a transient test case are untested (Chaperone `Planning/FIELD_KPI_SHAPES_PLAN.md` step 4). A new requirement shape (lock-step): the Modelica Requirements library gains `ChecksInFixedWindow.RegionFraction`, the same check over the n places of a discretized model at every instant. `examples/` gain two usages of it.

## v0.22.0 — 2026-12-03

- `enum def UncertaintyMethod` gains `combined`: an uncertainty that combines independent sources of different kinds -- a numerical one (`gridConvergence`) and a parametric one (`monteCarlo`, `polynomialChaos`) -- after ASME V&V 20. Each half-width over its coverage factor is a standard uncertainty; they add by root-sum-square, side by side, expanded to the stated confidence; a `statedEstimate` is a bound and adds linearly. Chaperone (`Planning/MODAL_UNCERTAINTY_PLAN.md` step 4) writes it for a mode table whose band combines the grid study per mode with a Monte Carlo over the material's modulus, density and loss factor, and for a value stated by a trace and an overlay of different kinds. No requirement shape changed; the Modelica Requirements library takes any half-widths and gains nothing.

## v0.21.0 — 2026-12-02

- The mode selector by effective mass (Chaperone `Planning/MODE_TABLE_PLAN.md` Q2): `ModeDamping`, `ModeFrequencyAtLeast` and `ModeFrequencyAtMost` gain `massAtLeast` (`Real`, the fraction of the total mass, 0.1 for 10 %) and `massAxis` (`enum def MassAxis { x; y; z; }`), bound together or not at all: *every mode [with a frequency ...] carrying at least <p> % of the mass in <axis> shall have ...*. Only the modes that carry at least that effective-mass fraction in the axis are held to the bound; a field solver's mode table gives the fractions (its `meff_<axis>` columns), a linearization's state matrix has none, and a requirement with the selector is then untested. A new requirement shape (lock-step): the Modelica Requirements library already has the block's side, `LinearAnalysis.ModeTableCheck`'s `meff` and `meffMin` (0.20.0), and gains nothing. `examples/` gain a usage of it.

## v0.20.0 — 2026-12-02

- `requirement def PhaseWithinCurve`: the phase of a frequency response held to a curve over frequency, *the phase from <u> to <y> shall stay below / above / within <curve>*, with `input`, `output`, `curve` (a DATA node of KIND `phase_curve`: Hz and degrees, (f, lower, upper) rows for `within`) and `side` (`EnvelopeSide`), as `GainWithinCurve` holds the gain. Chaperone evaluates it in Python: on a linearization, the phase of G unwrapped from the curve's lowest frequency; on a field solver's frequency-response samples, unwrapped sample to sample, with a warning when two samples differ by more than 90 degrees (Chaperone `Planning/FRF_PLAN.md` step 6). A new requirement shape (lock-step): the Modelica Requirements library gains no block, the frequency-response family being Python-only. `examples/` gain a usage of it. The version follows the Requirements library the corpus uses, 0.20.0.

## v0.19.1 — 2026-11-30

- `calc def LimitCurve(table, x)`: the limit of a DATA node of KIND `limit_curve`, (x, limit) rows read linearly at x; outside its range the requirement is not applicable. It is the one-signal counterpart of `LimitTable(table, x, y)`: `require constraint { plant.'the tip vibration amplitude' <= LimitCurve("DATA-FS-CL-AmplitudeLimit", plant.'the excitation frequency') }` (Chaperone, `Planning/FIELD_SOLVER_PLAN.md` G1: a harmonic amplitude against a limit over the excitation frequency). No requirement shape changed: it is a limit inside the `hold` comparison, like `LimitTable`. The Modelica side is MSL's `CombiTable1Ds` (the Requirements library gains no block).

## v0.19.0 — 2026-11-30

- `ChaperoneUnits`: `MPa` (megapascal), the stress unit of the finite-element KPIs Chaperone checks (`FieldKpi`, v0.18.0). The SI library of SysML v2 has `Pa` but not this prefixed form, so a quantity written `[MPa]` did not resolve. The Modelica side is Requirements `Units.Conversions.from_MPa` / `to_MPa` (MBILLC/Requirements#28). The version follows the Requirements library the corpus uses, 0.19.0.

## v0.18.0 — 2026-11-30

- Binding patterns (Chaperone, `Planning/FIELD_SOLVER_PLAN.md`): `attribute def FieldKpi`, a signal that is a key performance indicator of a field-solver (CFD, finite-element) result -- its quantity, region, operator, reduction over iterations or time, unit, one extraction per solver tool (solver-neutral: `<tool>: <extractor> [sha256 <hex>]`), and, where they apply, the conversion, the convergence criterion, the stress measure, the averaging, the singularity treatment and the frequency band. A subject attribute owns one usage of it; a usage that leaves a mandatory attribute unbound is refused. `attribute def Uncertainty` (lower and upper half-widths in the value's unit, confidence, method, note; `Planning/UNCERTAINTY_PLAN.md`) is its optional `uncertainty` slot and usable on any signal; `enum def UncertaintyMethod` is the uncertainty plan's list of methods. `PATTERNS.md` gains a table of the binding patterns and keeps the paragraph on comparisons (now written by the generator); `examples/FieldKpi.sysml`. No requirement shape changed; the Modelica Requirements library gains no block (its `Units.Conversions.from_MPa` / `to_MPa` serve the stress unit).

## v0.17.0 — 2026-11-18

- `ChaperoneMetadata`: `ChaperoneActivity` gets `inspectedItem` (`item` is a keyword), `expectedType` and `connectedTo`, the fields `ITEM`, `EXPECTED_TYPE` and `CONNECTED_TO` of an Inspection activity that Chaperone checks against the plant's Modelica source (architectural requirements verified by inspection; Chaperone `Planning/MODELICA_TRACEABILITY_PLAN.md`, item 1). Multi-line values (one name per line) are one string, as `description` is. No requirement shape changed; the Modelica Requirements library is not affected.

## v0.16.0 — 2026-11-09

- Phasors (Chaperone, `Planning/MSL_PHRASEBOOK_SURVEY.md`, step 5): a glossary phasor is an attribute typed `ScalarValues::Complex`, its unit in `@ChaperoneSignal`, and the parts a requirement names are attributes nested in it: `magnitude`, `'phase angle'`, `'real part'`, `'imaginary part'` and `'phase angle relative to <another phasor>'`, typed by their ISQ value types. The `ChaperoneSignal` doc and the README say so; no definition changed. The Modelica side is Requirements 0.17.0 (`Units.Phasors`).

## v0.15.0 — 2026-11-09

- `ChaperoneUnits`: display units of the quantities of the MSL's components (Chaperone, `Planning/MSL_PHRASEBOOK_SURVEY.md`, step 4) that the SI library of SysML v2 lacks: `kOhm`, `MOhm`, `mOhm` (resistance); `uF`, `nF`, `pF` (capacitance); `'kV⋅A'` and `kvar` (apparent and reactive power); `'A⋅h'` (charge); `'kJ/(kg⋅K)'` (specific heat capacity); `'mPa⋅s'` (dynamic viscosity); `mT` (magnetic flux density). The coherent SI units of that step (`'Ω'`, `S`, `F`, `'V⋅A'`, `var`, `C`, `'J/(kg⋅K)'`, `'Pa⋅s'`, `'W/(m⋅K)'`, `'W/(m²⋅K)'`, `'J/K'`, `'K/W'`, `'W/m²'`, `'kg⋅m²'`, `T`, ...) are the SI library's, and `g/cm3`, `cm2`, `mm2` and `bar/s` are composed from units it, or this package, defines. The Modelica side is Requirements 0.16.0.

## v0.14.4 — 2026-11-09

- `ChaperoneUnits`: `mH`, `uH` (inductance) and `mWb` (magnetic flux), display units of quantities the MSL's connectors carry (Chaperone, `Planning/MSL_PHRASEBOOK_SURVEY.md`, step 3). The SI library of SysML v2 has `H` and `Wb` but not these prefixed forms. The other display units of that step (`deg/s`, `deg/s2`, `l/min`, `m3/h`, `kJ/kg`, `g/kg`) are composed from units the SI library defines, and need nothing here. The Modelica side is Requirements 0.15.0.

## v0.14.3 — 2026-11-07

- `ChaperoneUnits`: `bar` has no short name. `<bar> bar` named it twice, and SysON v2026.11.0 does not resolve an element whose short name equals its name (eclipse-syson/syson#2106), so `2[bar]` lost its unit there. `[bar]` is written and read as before.

## v0.14.2 — 2026-11-07

- `examples/ExampleLibrary.sysml` writes `<=` and `>=` on Reals. `PATTERNS.md` and the README state the rule and its one exception, the eigenvalue family.
- `ChaperoneMetadata`: `rtol` on a verification case is now `relativeTolerance`, the name SysPhS 2's analysis case uses, as `startTime` and `stopTime` already are. Nothing is imported from SysPhS.

## v0.14.1 — 2026-11-06

- `ChaperoneMetadata`: `ChaperoneRewrite`, on a Derivation connection: status, approver, date, what was refused.
- `examples/Derivation.sysml`: an original, its rewrite, and a partial refusal.
- CI: `sysmlpy analyze` on the three packages. `PATTERNS.md`: a stray separator.

## v0.14.0 — 2026-11-06

First release, written against Requirements 0.14.0.

- `ChaperoneRequirements`: one requirement definition per temporal shape, scope, trigger, excursion and depth attributes, and the functions their expressions use.
- `ChaperoneMetadata`: metadata for requirements, signals, components, data, verification cases and verdicts.
- `ChaperoneUnits`: `ms`, `kPa`, `bar`, `mbar`, `kft`, `rpm`, `rev/min`, `%`.
- CI: the OMG pilot implementation 0.63.1 (release 2026-09.1) loads the library and the examples without errors.

## Copyright

Copyright © 2026 Model Based Innovation LLC. All rights reserved.
