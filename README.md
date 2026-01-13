![BRAPH 2](braph2banner.png)

[![BRAPH 2](https://img.shields.io/badge/Bluesky-BRAPH%202-blue?style=social&logo=bluesky&url=https%3A%2F%2Fbraph2software.bsky.social)](https://braph2software.bsky.social)
[![BRAPH 2](https://img.shields.io/twitter/url?label=BRAPH%202&style=social&url=https%3A%2F%2Ftwitter.com%2Fbraph2software)](https://twitter.com/braph2software)
[![cite us](https://img.shields.io/badge/DOI-10.1088%2F2632--2153%2Fac7b69-blue)](https://doi.org/10.1088/2632-2153/ac7b69)
[![IOPScience](https://img.shields.io/badge/IOPScience-MLST-7a3ef0)](https://iopscience.iop.org/article/10.1088/2632-2153/ac7b69)

# BRAPH 2 GapNet

**BRAPH 2 GapNet** introduces the **GapNet** training approach for **highly incomplete datasets** in the BRAPH 2 ecosystem.

This repository is **not intended to replicate the published results** (those are already provided in the original GapNet repository):
- Reference implementation and result reproduction: https://github.com/softmatterlab/GapNet

Instead, this distribution is meant to:
- provide a clean **BRAPH 2 pipeline** version of the method,
- make GapNet reusable as a BRAPH 2 building block,
- and help extend the GapNet concept **beyond classification** (e.g., clustering, representation learning, regression, or other downstream analyses inside BRAPH 2 workflows).

The method is introduced in:
> Chang et al., *Neural network training with highly incomplete medical datasets*, Machine Learning: Science and Technology (2022).  
> https://doi.org/10.1088/2632-2153/ac7b69

This distribution reuses the core infrastructure of the standard BRAPH 2 distribution. For a general introduction to BRAPH 2, please refer to the main BRAPH 2 repository and its tutorials.

## What GapNet does

Most neural networks require complete feature vectors. GapNet addresses **missing features** by:
1. **splitting** the dataset into subsets where specific feature blocks are complete,
2. training **multiple subnetworks** on those subsets,
3. and then **combining / fine-tuning** them into a single model using the available complete data.

This makes it practical to train on datasets with severe missingness without relying on heavy imputation.

<p align="center">
  <img src="https://github.com/user-attachments/assets/c9ae9f5d-7173-429d-a8b6-e6e72276250f"
       alt="GapNet example: 5 subclusters recovered under 50% missingness"
       width="100%">
</p>

> **Example (GapNet + VAE result)**  
> This figure shows a real analysis result obtained using **GapNet** together with a **variational autoencoder (VAE)** on a dataset with ~50% missingness.  
> Each subject has **five scores** (which can be interpreted as, for example, cognitive scores), and the cohort contains **five underlying subgroups** (Groups 1–5).  
> The **rightmost column** shows the **2D VAE latent space**, where the five subgroups form **five clearly separated sub-clusters**.

## BRAPH 2 GapNet pipeline and folder structure

Within this repository, the GapNet pipeline is organised under:

- `braph2gapnet/pipelines/GapNet/`

## Software requirements

To run **BRAPH 2 GapNet**, you need:

### MATLAB
- MATLAB (R2022a or later recommended)
- Toolboxes:
  - **Statistics and Machine Learning Toolbox**
  - **Deep Learning Toolbox**
  - **Parallel Computing Toolbox** (optional)

## Software compilation (optional)

The compiled version of this distribution is already included in this repository under the braph2gapnet folder. If you extend the pipelines, you can recompile using the BRAPH 2 Genesis mechanism:

```
braph2genesis('braph2gapnet_config.m');
```
Before recompiling, remove the existing braph2gapnet folder and take it off the MATLAB path to avoid conflicts.

## Citing

If you use BRAPH 2 GapNet, please cite:

> Chang et al., *Neural network training with highly incomplete medical datasets*, Machine Learning: Science and Technology (2022).  
> [https://doi.org/10.1088/2632-2153/ac7b69

> Chang et al., *BRAPH 2: a flexible, open-source, reproducible, community-oriented, easy-to-use framework for network analyses in neurosciences* (preprint).
> [biorXiv:10.1101/2025.04.11.648455](https://doi.org/10.1101/2025.04.11.648455)
