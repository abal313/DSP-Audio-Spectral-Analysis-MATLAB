# Digital Signal Processing (DSP) & Spectral Analysis Suite in MATLAB

**Author:** Abolfazl Alizadeh (*Department of Electrical Engineering, Ferdowsi University of Mashhad — Course Grade: 20/20*)

---

## 1. Acoustic Echo Synthesis & Inverse IIR Cancellation (`01_Echo_Cancellation_IIR`)
- **Code:** [`voice.m`](01_Echo_Cancellation_IIR/voice.m)
- **Formulation & Results:** Synthesizes an acoustic echo ($N = 20,000$ samples $\approx 0.454\text{ s}$ delay, $\alpha = 0.7$ at $F_s = 44.1\text{ kHz}$) via $H_{\text{echo}}(z) = 1 + \alpha z^{-N}$ and reconstructs the clean speech signal using both an in-place recursive difference loop ($x[n] = y[n] - \alpha x[n-N]$) and an inverse IIR filter $H_{\text{cancel}}(z) = (1 + \alpha z^{-N})^{-1}$.

![Echo Cancellation Results](01_Echo_Cancellation_IIR/figures/01_echo_cancellation_results.png)

---

## 2. Fast Block Filtering via FFT Overlap-Add Method (`02_Overlap_Add_Fast_Convolution`)
- **Code:** [`Average.m`](02_Overlap_Add_Fast_Convolution/Average.m)
- **Formulation & Results:** Benchmarks direct time-domain linear convolution (`conv`) against FFT-based **Overlap-Add (OAM)** block filtering ($L = 512$, $M = 32$ FIR moving-average filter, $N_{\text{fft}} = 1024$ across $259$ blocks), analyzing computational overhead for short FIR kernels ($M \ll L$) and block-boundary indexing effects.

![Time Domain Waveforms](02_Overlap_Add_Fast_Convolution/figures/01_time_domain_waveforms.png)
![Frequency Spectra](02_Overlap_Add_Fast_Convolution/figures/02_frequency_spectra_and_sinc_response.png)
![Zoomed Error Analysis](02_Overlap_Add_Fast_Convolution/figures/03_zoomed_comparison_and_absolute_error.png)
![Impulse Response & Block Structure](02_Overlap_Add_Fast_Convolution/figures/04_filter_impulse_response_and_block_structure.png)

---

## 3. DTMF Touch-Tone Synthesis & Adaptive Variable-Length Decoder (`03_DTMF_TouchTone_Adaptive_Decoder`)
- **Code:** [`project3.m`](03_DTMF_TouchTone_Adaptive_Decoder/project3.m), [`ttdecode.m`](03_DTMF_TouchTone_Adaptive_Decoder/ttdecode.m), [`ttdecode_advanced.m`](03_DTMF_TouchTone_Adaptive_Decoder/ttdecode_advanced.m), [`Xdtft.m`](03_DTMF_TouchTone_Adaptive_Decoder/Xdtft.m)
- **Formulation & Results:** Synthesizes standard ITU-T dual-tone multi-frequency (DTMF) keypad signals at $f_s = 8192\text{ Hz}$, performs 2048-point zero-padded FFT spectral peak identification, and implements an adaptive energy-envelope (`movmean` window = 50) and edge-detection (`diff`) segmentation algorithm to decode irregular variable-duration key presses.

![DTMF DTFT Magnitude](03_DTMF_TouchTone_Adaptive_Decoder/figures/01_dtft_magnitude_digits_2_and_9.png)

---

## 4. Lossy Audio Compression via Manual Orthogonal DCT-II Matrix (`04_Manual_DCT_Audio_Compression`)
- **Code:** [`project4.m`](04_Manual_DCT_Audio_Compression/project4.m)
- **Formulation & Results:** Constructs the $512\times 512$ orthogonal Type-II Discrete Cosine Transform (**DCT-II**) operator matrix $D$ and its transpose inverse $\text{IDCT} = D^T$ from scratch. Evaluates energy-compaction magnitude thresholding across $10\%, 25\%, 50\%, 75\%,$ and $90\%$ coefficient pruning:
  - $10\%$ Compression: $\text{SNR} = 83.55\text{ dB}$, $\text{MSE} = 6.15\times 10^{-11}$
  - $50\%$ Compression: $\text{SNR} = 58.42\text{ dB}$, $\text{MSE} = 2.00\times 10^{-8}$
  - $90\%$ Compression: $\text{SNR} = 21.72\text{ dB}$, $\text{MSE} = 9.38\times 10^{-5}$

![SNR and MSE vs Compression](04_Manual_DCT_Audio_Compression/figures/01_snr_and_mse_vs_compression_ratio.png)
![Reconstructed Audio Waveforms](04_Manual_DCT_Audio_Compression/figures/02_reconstructed_waveforms_10_to_90_percent.png)

---

## 5. Nyquist-Shannon Signal Reconstruction: Sinc vs. Linear Interpolation (`05_Nyquist_Signal_Reconstruction`)
- **Code:** [`project5.m`](05_Nyquist_Signal_Reconstruction/project5.m)
- **Formulation & Results:** Compares windowed-sinc bandlimited interpolation against piecewise-linear triangular interpolation ($T = 1/2$, $T_i = 1/8$) on a bandlimited cosine wave $x_1(t) = \cos(8\pi t/5)$ and a non-bandlimited finite triangular pulse $x_2(t) = (1 - |t|/2)\,\mathbb{I}(|t|\le 2)$, contrasting exact bandlimited recovery against Gibbs phenomenon ringing at sharp corners.

![Signal Reconstruction Comparison](05_Nyquist_Signal_Reconstruction/figures/01_nyquist_sinc_vs_linear_reconstruction.png)

---

## 6. Multirate Signal Processing: Upsampling, Downsampling & Anti-Aliasing (`06_Multirate_DSP_AntiAliasing`)
- **Code:** [`parta06.m`](06_Multirate_DSP_AntiAliasing/parta06.m) through [`partF06.m`](06_Multirate_DSP_AntiAliasing/partF06.m)
- **Formulation & Results:** Analyzes discrete-time $\text{sinc}^2$ pulses ($x_1[n] = \text{sinc}^2(0.4(n-62))$ with triangular spectrum width $\pm 0.8\pi$, and $x_2[n] = \text{sinc}^2(0.2(n-62))$ with width $\pm 0.4\pi$):
  - **Upsampling ($L = 3$):** Demonstrates $3\times$ spectral compression and periodic spectral imaging across $[0, 2\pi]$.
  - **Downsampling ($M = 2$) & Anti-Aliasing:** Shows severe spectral folding (aliasing plateau at $0.94$) in the wideband signal $x_{d1}[n]$ ($\omega_{\max} = 0.8\pi > \pi/2$) versus alias-free decimation in $x_{d2}[n]$, and eliminates aliasing via a 65-tap ($L=32$) Hamming-windowed low-pass FIR pre-filter ($\omega_c = 0.5\pi$).

![Time Domain Sinc2 Signals](06_Multirate_DSP_AntiAliasing/figures/01_time_domain_sinc2_signals.png)
![Original DTFT Spectra](06_Multirate_DSP_AntiAliasing/figures/02_dtft_magnitude_spectra_triangular.png)
![Upsampled Spectra L=3](06_Multirate_DSP_AntiAliasing/figures/03_upsampled_spectra_L3_imaging.png)
![Downsampled Aliasing Comparison](06_Multirate_DSP_AntiAliasing/figures/06_downsampled_dtft_M2_normalized_freq.png)
![Anti-Aliasing Filtered Time Domain](06_Multirate_DSP_AntiAliasing/figures/08_anti_aliasing_filtered_time_domain.png)
![Anti-Aliasing Filtered DTFT](06_Multirate_DSP_AntiAliasing/figures/09_downsampled_dtft_with_anti_aliasing_filter.png)

---

## 7. Geometric Interpretation of Discrete-Time Frequency Response (`07_Geometric_PoleZero_FreqResponse`)
- **Code:** [`ZtransformEx_Full.m`](07_Geometric_PoleZero_FreqResponse/ZtransformEx_Full.m), [`freqzTest.m`](07_Geometric_PoleZero_FreqResponse/freqzTest.m), [`Part10a.m`](07_Geometric_PoleZero_FreqResponse/Part10a.m), [`dpzplot.m`](07_Geometric_PoleZero_FreqResponse/dpzplot.m)
- **Formulation & Results:** Computes $|H(e^{j\omega})|$ and $\angle H(e^{j\omega})$ geometrically from the lengths and angles of pole/zero vectors evaluated at 512 points around the unit circle $e^{j\omega}$ for three LTI systems:
  1. $H_1(z) = \frac{1}{1 - 0.9z^{-1} + 0.81z^{-2}}$ (Resonant complex pole pair at $r=0.9, \theta = \pm \pi/3$, producing twin magnitude peaks of $6.06 \approx 15.65\text{ dB}$).
  2. $H_2(z) = \frac{1 - 0.5z^{-1}}{1 - 0.9z^{-1} + 0.81z^{-2}}$ (Demonstrating how a zero at the origin $z=0$ adds linear phase $\omega$ without altering magnitude, while a real zero at $z=0.5$ shapes the passband).
  3. $H_3(z) = \frac{0.25 - \frac{\sqrt{3}}{2}z^{-1} + z^{-2}}{1 - \frac{\sqrt{3}}{2}z^{-1} + 0.25z^{-2}}$ (2nd-order **All-Pass** system with conjugate-reciprocal pole-zero pairs at $r_p = 0.5$ and $r_z = 2.0$, yielding a strictly flat magnitude response $|H_3(e^{j\omega})|_{\text{geom}} = 4.0$ and $0\text{ dB}$ after scaling by the leading coefficient $b_0 = 0.25$).

![H1 Geometric Response](07_Geometric_PoleZero_FreqResponse/figures/02_H1_geometric_magnitude_and_phase.png)
![H2 Pole-Zero Diagram](07_Geometric_PoleZero_FreqResponse/figures/04_H2_pole_zero_diagram.png)
![H3 All-Pass Pole-Zero Diagram](07_Geometric_PoleZero_FreqResponse/figures/05_H3_allpass_pole_zero_diagram.png)
![H3 Geometric vs freqz Comparison](07_Geometric_PoleZero_FreqResponse/figures/14_H3_geometric_vs_freqz_overlay.png)

---

> **Attribution Note:** `07_Geometric_PoleZero_FreqResponse/dpzplot.m` is a standard textbook pole-zero plotting utility (*Computer Explorations in Signals and Systems using MATLAB*, Buck, Daniel & Singer, Prentice Hall, 1997) retained for verification alongside original scripts.
