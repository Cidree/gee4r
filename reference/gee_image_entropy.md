# Computes the windowed entropy for each band using the specified kernel centered on each input pixel

Computes the windowed entropy for each band using the specified kernel
centered on each input pixel. Entropy is computed as -sum(p \* log2(p)),
where p is the normalized probability of occurrence of the values
encountered in each window.

## Usage

``` r
gee_image_entropy(image, kernel)
```

## Source

Earth Engine API reference
(<https://developers.google.com/earth-engine/apidocs>), (c) Google LLC,
licensed under CC BY 4.0.

## Arguments

- image:

  (`Image<unknown bands>`) The image for which to compute the entropy.

- kernel:

  (`Kernel`) A kernel specifying the window in which to compute.

## Value

A lazy Earth Engine object of type `Image`.

## Details

Calls the Earth Engine algorithm `Image.entropy`.
