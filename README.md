# EEE 321 · Signals and Systems

**Şevval Erbay · Bilkent University · Fall 2024**

In these six MATLAB labs, I studied discrete-time signals, convolution, Fourier series and digital filters. In one experiment, I used a balloon pop recorded at seat V176 in Bilkent’s Odeon to estimate how a violin would sound from that seat.

## Lab guide

| Lab | Experiment | Files |
| --- | --- | --- |
| [1 · Discrete-time cosines](Lab%201/) | Generated 12 sequences and compared their periods, frequencies and phase shifts over 128 samples. | [Brief](Lab%201/eee321-2024f-Lab1.pdf) · [Report and code](Lab%201/LAB%201.pdf) |
| [2 · Convolution](Lab%202/) | Implemented the convolution sum with nested loops and compared the numerical output with analytical solutions for six inputs. | [Brief](Lab%202/eee321-2024f-Lab2.pdf) · [Report and code](Lab%202/LAB%202.pdf) |
| [3 · Room acoustics](Lab%203/) | Convolved an anechoic violin recording with the measured impulse response and plotted the input, response and output. | [Brief](Lab%203/eee321-2024f-Lab3.pdf) · [Report](Lab%203/LAB%203.pdf) · [MATLAB](Lab%203/h_output.m) · [Alternate script](Lab%203/lab3.m) |
| [4 · Fourier series](Lab%204/) | Compared partial sums for a rectangular pulse train and two rectified cosine waveforms. Examined the Gibbs phenomenon near the pulse edges. | [Brief](Lab%204/eee321-2024f-Lab4.pdf) · [Report](Lab%204/LAB%204_merged.pdf) · [Q1](Lab%204/Lab4Q1.m) · [Q2](Lab%204/Lab4Q2.m) · [Q3](Lab%204/Lab4Q3.m) |
| [5 · FIR filtering](Lab%205/) | Placed 16 zeros on the unit circle to design a 17-tap finite impulse response filter. Tested it on chirps and audio recordings. | [Brief](Lab%205/eee321-2024f-Lab5.pdf) · [Report](Lab%205/LAB%205.pdf) · [MATLAB](Lab%205/a8.m) |
| [6 · IIR filtering](Lab%206/) | Designed an infinite impulse response filter from poles and zeros. Used a recursive difference equation to compute the impulse response and filter chirps. | [Brief](Lab%206/eee321-2024f-Lab6.pdf) · [Report](Lab%206/LAB%206.pdf) · [MATLAB](Lab%206/a8.m) · [Voice experiment](Lab%206/untitled2.m) |

## Exploring the results

**Fourier series.** Figures 9 and 10 of the Lab 4 report show the rectangular pulse approximation with 75 and 150 harmonics. Adding harmonics narrows the region of oscillation around each jump, but the overshoot persists.

**Filter responses.** Run this example from the repository root in MATLAB to plot the Lab 5 chirp before and after FIR filtering, then inspect the first 250 samples of the Lab 6 IIR impulse response. It uses only the saved MAT files.

```matlab
x = load('Lab 5/x_f.mat');
y = load('Lab 5/y1_f.mat');
h = load('Lab 6/hn.mat');

subplot(2,1,1)
plot(0:numel(x.x_f)-1, x.x_f, 0:numel(y.y1_f)-1, y.y1_f)
legend('Input chirp', 'FIR output')
xlabel('Sample index')
subplot(2,1,2)
stem(0:numel(h.hn)-1, h.hn, '.')
title('IIR impulse response')
xlabel('Sample index')
```

The 1,024-sample chirp produces 1,040 samples after full convolution with the 17-tap FIR filter.

## Running the lab scripts

- **Labs 1–2.** The MATLAB listings begin on PDF page 20 of Lab 1 and PDF page 19 of Lab 2. Both are in the report appendices.
- **Labs 3–6.** Set MATLAB’s current folder to the relevant lab before running a script. Labs 5 and 6 each have a different `a8.m`. Some scripts play audio or overwrite existing output files, so use a working copy to preserve the originals.
- **Toolboxes.** Labs 4–6 use Symbolic Math Toolbox. Lab 6 also uses Signal Processing Toolbox for `zplane` and `zp2tf`.
- **Lab 4 spectrum.** In [Lab4Q1.m](Lab%204/Lab4Q1.m), replace `ak(31) = 4/3;` with `ak(k == 0) = 4/3;` before plotting. For `k = -20:20`, the DC coefficient belongs at index 21.
- **Saved data.** Lab 5’s chirp calculations are commented out in `a8.m`. The folder includes the resulting MAT files. In Lab 6, both `y_1.mat` and `y_2.mat` store a variable named `y_2`, so load each file into a separate structure.

## License

[CC0 1.0 Universal](LICENSE)
