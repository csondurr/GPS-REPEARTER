# GPS Repeater and GNSS Signal-Processing Research Archive

A MATLAB-based archive for studying recorded GPS/GNSS intermediate-frequency or I/Q data with SoftGNSS-derived processing components.

> The GitHub repository URL retains the legacy spelling `GPS-REPEARTER`. The project title and documentation use the correct term **GPS Repeater**.

## Scope

The repository supports offline examination of a software-defined GPS receiver chain:

- input-signal inspection;
- satellite acquisition and tracking;
- navigation-message processing;
- positioning-related outputs;
- controlled research on recorded or simulated signals.

This repository does **not** authorize radiating GNSS signals. Active repeaters, rebroadcast systems, and spoofing experiments can interfere with navigation services and may be illegal without explicit authorization and suitable containment.

## Third-party provenance

The processing tree under `third_party/SoftGNSS` contains SoftGNSS and GNSS-SDR simulation-derived material. Original copyright notices and license files are preserved inside that tree. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

The root MIT License applies only to original repository-level material and modifications for which Cem Sondur holds the rights. It does not replace upstream licenses.

## Requirements

- MATLAB compatible with the included SoftGNSS routines
- recorded or legally generated IF/IQ sample data
- sufficient memory and storage for the selected capture

Exact entry scripts and configuration depend on the selected upstream workflow. Inspect its README and settings files before running.

## Safe research workflow

1. Use only recorded, simulated, or shielded-test data that you are authorized to process.
2. Read the applicable upstream README under `third_party/SoftGNSS`.
3. Configure sample rate, IF, data type, capture duration, and receiver parameters.
4. Run acquisition before tracking.
5. Confirm satellite/channel lock and navigation-data validity.
6. Archive the exact configuration and input hash with every reported result.

## Repository structure

```text
.
├── README.md
├── THIRD_PARTY_NOTICES.md
├── third_party/
│   └── SoftGNSS/
├── docs/
│   └── VALIDATION.md
├── CITATION.cff
├── CONTRIBUTING.md
├── SECURITY.md
└── LICENSE
```

## Limitations

- No standard sample capture and expected-output fixture is currently published.
- The complete tree is not certified against a reference receiver.
- Receiver success on one recording does not establish robustness to different front ends, oscillators, interference, dynamics, or propagation.
- Operational navigation and active RF transmission are outside the validated scope.


## Repository maintenance

**Evidence boundary:** Offline software/research archive with third-party receiver components; no operational-navigation certification or authorized over-the-air repeater validation is claimed.

- [Validation record](docs/VALIDATION.md)
- [Contribution guide](CONTRIBUTING.md)
- [Security policy](SECURITY.md)
- [Citation metadata](CITATION.cff)

## License

Original work by Cem Sondur is distributed under the [MIT License](LICENSE). Third-party components remain under their original licenses.

